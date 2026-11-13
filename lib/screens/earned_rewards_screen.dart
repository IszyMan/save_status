import 'package:flutter/material.dart';

import '../services/rewards_api_service.dart';
import '../theme/app_theme.dart';
import 'reward_redemption_screen.dart';
import 'reward_history_screen.dart';

class EarnedRewardsScreen extends StatefulWidget {
  const EarnedRewardsScreen({super.key});

  @override
  State<EarnedRewardsScreen> createState() =>
      _EarnedRewardsScreenState();
}

class _EarnedRewardsScreenState extends State<EarnedRewardsScreen> {
  final RewardsApiService _api = RewardsApiService();

  List<Map<String, dynamic>> _rewards = [];

  bool _loading = true;
  bool _refreshing = false;

  String? _error;

  bool _openingHistory = false;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  List<Map<String, dynamic>> _asMapList(dynamic value) {
    if (value is! List) return [];

    return value
        .whereType<Map>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }


  Future<void> _openRewardHistory() async {
    if (_openingHistory) return;

    setState(() {
      _openingHistory = true;
    });

    try {
      final response = await _api.getEnrolments();

      final enrolments = _asMapList(
        response['enrolments'],
      );

      if (!mounted) return;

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
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not open reward history: '
                '${error.toString().replaceFirst('Exception: ', '')}',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _openingHistory = false;
        });
      }
    }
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

  DateTime? _parseApiDate(dynamic value) {
    if (!_hasValue(value)) return null;

    final normalized = value.toString().trim().replaceFirst(' ', 'T');

    final hasZone = RegExp(
      r'(Z|[+-]\d{2}:?\d{2})$',
      caseSensitive: false,
    ).hasMatch(normalized);

    // Preserves the Africa/Lagos assumption used by
    // your existing campaign progress screen.
    return DateTime.tryParse(
      hasZone ? normalized : '$normalized+01:00',
    )?.toLocal();
  }

  List<Map<String, dynamic>> _collectEarnedRewards(
      List<Map<String, dynamic>> enrolments,
      ) {
    final rewards = <Map<String, dynamic>>[];
    final seenIds = <String>{};

    for (final enrolment in enrolments) {
      final tasks = _asMapList(enrolment['tasks']);

      for (final progress in tasks) {
        final task = _asMap(progress['task']);
        final bundles = _asMapList(progress['bundles']);

        for (final reward in _asMapList(progress['rewards'])) {
          final rewardId =
              reward['reward_id']?.toString().trim() ?? '';

          final status =
              reward['status']?.toString().trim().toLowerCase() ?? '';

          if (rewardId.isEmpty ||
              status != 'earned' ||
              _hasSubmittedRedemption(reward) ||
              !seenIds.add(rewardId)) {
            continue;
          }

          rewards.add({
            ...reward,
            'campaign_name':
            enrolment['campaign_name']?.toString() ??
                'Reward offer',
            'task_title':
            task['title']?.toString() ?? 'Completed task',
            'bundles': bundles,
          });
        }
      }
    }

    rewards.sort((a, b) {
      final aDate = _parseApiDate(a['earned_at']);
      final bDate = _parseApiDate(b['earned_at']);

      if (aDate == null && bDate == null) return 0;
      if (aDate == null) return 1;
      if (bDate == null) return -1;

      return bDate.compareTo(aDate);
    });

    return rewards;
  }

  Future<void> _refresh() async {
    if (!mounted || _refreshing) return;

    setState(() {
      _refreshing = true;
      _error = null;
    });

    try {
      final response = await _api.getEnrolments();

      final rewards = _collectEarnedRewards(
        _asMapList(response['enrolments']),
      );

      if (!mounted) return;

      setState(() {
        _rewards = rewards;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _error = error.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
          _refreshing = false;
        });
      }
    }
  }

  Future<void> _openRedemption(
      Map<String, dynamic> reward,
      ) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RewardRedemptionScreen(
          reward: reward,
          bundles: _asMapList(reward['bundles']),
        ),
      ),
    );

    if (mounted) {
      await _refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    final count = _rewards.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Earned Rewards'),
        actions: [
          TextButton(
            onPressed: _openingHistory ? null : _openRewardHistory,
            child: _openingHistory
                ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
              ),
            )
                : const Text('History'),
          ),
          IconButton(
            tooltip: 'Refresh rewards',
            onPressed: _refreshing ? null : _refresh,
            icon: _refreshing
                ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
              ),
            )
                : const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: _loading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : RefreshIndicator(
        onRefresh: _refresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 48),
          children: [
            const Text(
              'Your earned rewards',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Redeem your earned mobile data reward.',
              style: TextStyle(
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),

            if (_error != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Could not refresh your rewards.',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _error!,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: _refreshing ? null : _refresh,
                        child: const Text('Try again'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],

            if (_error == null && _rewards.isEmpty)
              _buildEmptyState(),

            if (_rewards.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE1F5EF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.card_giftcard_rounded,
                      color: Color(0xFF128C7E),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Congrats! $count ${count == 1 ? 'reward' : 'rewards'} '
                            'available to redeem',
                        style: const TextStyle(
                          color: Color(0xFF128C7E),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ..._rewards.map(_buildRewardCard),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(
            Icons.card_giftcard_rounded,
            size: 56,
            color: Color(0xFF128C7E),
          ),
          SizedBox(height: 16),
          Text(
            'No rewards waiting to be redeemed',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 8),
          Text(
              'Complete tasks to earn mobile data. '
                  'Your earned rewards will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRewardCard(Map<String, dynamic> reward) {
    final bundles = _asMapList(reward['bundles']);

    return Card(
      key: ValueKey(reward['reward_id']),
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                CircleAvatar(
                  backgroundColor: Color(0xFFE1F5EF),
                  child: Icon(
                    Icons.card_giftcard_rounded,
                    color: Color(0xFF128C7E),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Data reward',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  'Earned',
                  style: TextStyle(
                    color: Color(0xFF128C7E),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              reward['campaign_name']?.toString() ?? 'Reward offer',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              reward['task_title']?.toString() ?? 'Completed task',
              style: const TextStyle(
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _refreshing ||
                    _error != null ||
                    bundles.isEmpty
                    ? null
                    : () => _openRedemption(reward),
                child: const Text('Claim your data'),
              ),
            ),
            if (bundles.isEmpty) ...[
              const SizedBox(height: 8),
              const Text(
                'No data bundles are available right now. Please try again later.',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}