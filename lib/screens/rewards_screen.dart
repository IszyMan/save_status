import 'package:flutter/material.dart';

import '../services/rewards_api_service.dart';
import '../theme/app_theme.dart';
import 'campaign_progress_screen.dart';
import 'earned_rewards_screen.dart';
import 'reward_history_screen.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  final RewardsApiService _api = RewardsApiService();

  late Future<Map<String, dynamic>> _dataFuture;

  String? _joiningCampaignCode;
  String? _referralCode;

  @override
  void initState() {
    super.initState();
    _dataFuture = _loadData();
  }

  List<Map<String, dynamic>> _asMapList(dynamic value) {
    if (value is! List) return [];

    return value
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  Map<String, dynamic> _asMap(dynamic value) {
    if (value is Map) {
      return Map<String, dynamic>.from(value);
    }

    return {};
  }

  bool _hasValue(dynamic value) {
    return value != null && value.toString().trim().isNotEmpty;
  }

  int _intValue(dynamic value) {
    if (value is num) return value.toInt();

    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  String _errorMessage(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }

  bool _hasSubmittedRedemption(Map<String, dynamic> reward) {
    final redemption = _asMap(reward['redemption']);

    return _hasValue(redemption['id']) ||
        _hasValue(redemption['redemption_id']) ||
        _hasValue(redemption['submitted_at']) ||
        _hasValue(redemption['redeemed_at']) ||
        _hasValue(redemption['created_at']) ||
        _hasValue(reward['redemption_id']) ||
        _hasValue(reward['redeemed_at']);
  }

  int _getRewardCount(
      List<Map<String, dynamic>> enrolments, {
        required bool earnedOnly,
      }) {
    final ids = <String>{};

    for (final enrolment in enrolments) {
      for (final progress in _asMapList(enrolment['tasks'])) {
        for (final reward in _asMapList(progress['rewards'])) {
          final id = reward['reward_id']?.toString().trim() ?? '';

          if (id.isEmpty) continue;

          final submitted = _hasSubmittedRedemption(reward);
          final status =
              reward['status']?.toString().trim().toLowerCase() ?? '';

          if (earnedOnly) {
            if (status == 'earned' && !submitted) {
              ids.add(id);
            }
          } else if (submitted) {
            ids.add(id);
          }
        }
      }
    }

    return ids.length;
  }

  Future<Map<String, dynamic>> _loadData() async {
    final results = await Future.wait([
      _api.getDeviceProfile(),
      _api.getCampaigns(),
      _api.getEnrolments(),
    ]);

    final profile = _asMap(results[0]);
    final device = _asMap(profile['device']);

    _referralCode = device['referral_code']?.toString();

    return {
      'profile': profile,
      'campaigns': _asMap(results[1]),
      'enrolments': _asMap(results[2]),
    };
  }

  Future<void> _refresh() async {
    if (!mounted) return;

    final future = _loadData();

    setState(() {
      _dataFuture = future;
    });

    try {
      await future;
    } catch (_) {
      // FutureBuilder displays the error.
    }
  }

  Future<void> _openCampaignProgress(
      Map<String, dynamic> enrolment,
      ) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CampaignProgressScreen(
          enrolment: enrolment,
          referralCode: _referralCode,
        ),
      ),
    );

    if (mounted) {
      await _refresh();
    }
  }

  Future<void> _openEarnedRewards() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const EarnedRewardsScreen(),
      ),
    );

    if (mounted) {
      await _refresh();
    }
  }

  Future<void> _openRewardHistory(
      List<Map<String, dynamic>> enrolments,
      ) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RewardHistoryScreen(
          enrolments: enrolments,
        ),
      ),
    );

    if (mounted) {
      await _refresh();
    }
  }

  Future<void> _joinCampaign(String campaignCode) async {
    if (_joiningCampaignCode != null) return;

    setState(() {
      _joiningCampaignCode = campaignCode;
    });

    try {
      await _api.joinCampaign(campaignCode);

      final refreshedData = await _loadData();

      if (!mounted) return;

      setState(() {
        _dataFuture = Future.value(refreshedData);
      });

      final enrolmentsResponse = _asMap(
        refreshedData['enrolments'],
      );

      final enrolments = _asMapList(
        enrolmentsResponse['enrolments'],
      );

      Map<String, dynamic>? joinedEnrolment;

      for (final item in enrolments) {
        if (item['campaign_code']?.toString() == campaignCode) {
          joinedEnrolment = item;
          break;
        }
      }

      if (joinedEnrolment == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                'You joined the reward offer, but your progress could not be loaded. '
                    'Please refresh and try again.',
            ),
          ),
        );
        return;
      }

      await _openCampaignProgress(joinedEnrolment);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not join reward offer: ${_errorMessage(error)}',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _joiningCampaignCode = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rewards'),
        actions: [
          IconButton(
            tooltip: 'Refresh rewards',
            onPressed: _refresh,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: _dataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return _buildErrorState(snapshot.error!);
          }

          final data = snapshot.data ?? {};

          final campaignsResponse = _asMap(data['campaigns']);
          final enrolmentsResponse = _asMap(data['enrolments']);

          final campaigns = _asMapList(
            campaignsResponse['campaigns'],
          );

          final enrolments = _asMapList(
            enrolmentsResponse['enrolments'],
          );

          final enrolmentsByCode = <String, Map<String, dynamic>>{};

          for (final enrolment in enrolments) {
            final code =
                enrolment['campaign_code']?.toString() ?? '';

            if (code.isNotEmpty) {
              enrolmentsByCode[code] = enrolment;
            }
          }

          final earnedCount = _getRewardCount(
            enrolments,
            earnedOnly: true,
          );

          final historyCount = _getRewardCount(
            enrolments,
            earnedOnly: false,
          );

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 48),
              children: [
                _buildBanner(),

                const SizedBox(height: 26),

                // Available campaigns.
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Available reward offers',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      '${campaigns.length}',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                if (campaigns.isEmpty)
                  _buildEmptyCard()
                else
                  ...campaigns.map((campaign) {
                    final code = campaign['code']?.toString() ?? '';

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _buildCampaignCard(
                        campaign: campaign,
                        enrolment: enrolmentsByCode[code],
                      ),
                    );
                  }),

                const SizedBox(height: 24),

                // Earned rewards.
                _buildNavigationCard(
                  title: 'Earned Rewards',
                  subtitle: earnedCount == 0
                      ? 'Complete tasks to earn rewards.'
                      : '$earnedCount '
                      '${earnedCount == 1 ? 'reward' : 'rewards'} '
                      'waiting to be redeemed.',
                  action: 'View earned rewards',
                  icon: Icons.card_giftcard_rounded,
                  accent: const Color(0xFF7B2FF7),
                  background: const Color(0xFFEDE4FF),
                  badgeCount: earnedCount,
                  onTap: _openEarnedRewards,
                ),

                const SizedBox(height: 12),

                // Reward history.
                _buildNavigationCard(
                  title: 'Reward History',
                  subtitle: '$historyCount '
                      '${historyCount == 1 ? 'redemption' : 'redemptions'}. '
                      'View redemption details and delivery status.',
                  action: 'View history',
                  icon: Icons.history_rounded,
                  accent: const Color(0xFF128C7E),
                  background: const Color(0xFFE1F5EF),
                  onTap: () => _openRewardHistory(enrolments),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildErrorState(Object error) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.cloud_off_rounded,
              size: 48,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: 12),
            const Text(
              'Could not load your rewards.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage(error),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _refresh,
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationCard({
    required String title,
    required String subtitle,
    required String action,
    required IconData icon,
    required Color accent,
    required Color background,
    required VoidCallback onTap,
    int badgeCount = 0,
  }) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: background,
                child: Icon(
                  icon,
                  color: accent,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        if (badgeCount > 0) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: accent,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '$badgeCount',
                              semanticsLabel:
                              '$badgeCount rewards available to redeem',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      action,
                      style: TextStyle(
                        color: accent,
                        fontWeight: FontWeight.w800,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF7B2FF7),
            Color(0xFFF107A3),
            Color(0xFFFFB800),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.card_giftcard_rounded,
            color: Colors.white,
            size: 44,
          ),
          SizedBox(height: 16),
          Text(
            'Refer friends. Save statuses. Earn data.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Complete tasks to earn mobile data and track your progress.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCampaignCard({
    required Map<String, dynamic> campaign,
    required Map<String, dynamic>? enrolment,
  }) {
    final name =
        campaign['name']?.toString() ?? 'Reward offer';

    final description =
        campaign['description']?.toString() ?? '';

    final code = campaign['code']?.toString() ?? '';
    final tasks = _asMapList(campaign['tasks']);
    final isJoining = _joiningCampaignCode == code;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFFEDE4FF),
                  child: Icon(
                    Icons.emoji_events_rounded,
                    color: Color(0xFF7B2FF7),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          description,
                          style: const TextStyle(height: 1.45),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            if (tasks.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text(
                'Tasks to complete',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              ...tasks.map((task) {
                final title =
                    task['title']?.toString() ?? 'Complete task';

                final target = _intValue(task['target_count']);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle_outline_rounded,
                        size: 18,
                        color: Color(0xFF128C7E),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(title),
                      ),
                      if (target > 0) ...[
                        const SizedBox(width: 8),
                        Text(
                          'Target: $target',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              }),
            ],
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: enrolment != null
                  ? OutlinedButton(
                onPressed: () => _openCampaignProgress(enrolment),
                child: const Text('View progress'),
              )
                  : FilledButton(
                onPressed:
                code.isEmpty || _joiningCampaignCode != null
                    ? null
                    : () => _joinCampaign(code),
                child: isJoining
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                )
                    : const Text('Start earning'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyCard() {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              Icons.card_giftcard_rounded,
              size: 30,
              color: AppColors.textSecondary,
            ),
            SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'No reward offers available',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'New reward offers will appear here '
                        'when they are published and active.',
                    style: TextStyle(height: 1.45),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}