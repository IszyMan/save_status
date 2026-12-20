import 'package:flutter/material.dart';

import '../services/rewards_api_service.dart';
import 'campaign_progress_screen.dart';
import 'earned_rewards_screen.dart';
import 'reward_history_screen.dart';
import '../services/app_activity_service.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  static const _background = Color(0xFFF1F7F3);
  static const _ink = Color(0xFF102C24);
  static const _muted = Color(0xFF47665C);
  static const _green = Color(0xFF09634B);
  static const _forest = Color(0xFF063D31);
  static const _mint = Color(0xFFDBF2E7);
  static const _border = Color(0xFFDCE9E2);
  static const _lime = Color(0xFFD9F591);

  final RewardsApiService _api = RewardsApiService();
  final GlobalKey _tasksSectionKey = GlobalKey();

  late Future<Map<String, dynamic>> _dataFuture;

  String? _joiningCampaignCode;
  String? _referralCode;

  @override
  void initState() {
    super.initState();
    AppActivityService.instance.recordRewardsActivity('rewards_opened');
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
    return value is Map ? Map<String, dynamic>.from(value) : {};
  }

  String _text(dynamic value) => value?.toString().trim() ?? '';

  String _textOr(dynamic value, String fallback) {
    final text = _text(value);
    return text.isEmpty ? fallback : text;
  }

  int _intValue(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(_text(value)) ?? 0;
  }

  String _errorMessage(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }

  bool _hasSubmittedRedemption(Map<String, dynamic> reward) {
    final redemption = _asMap(reward['redemption']);

    return [
      redemption['id'],
      redemption['redemption_id'],
      redemption['submitted_at'],
      redemption['redeemed_at'],
      redemption['created_at'],
      reward['redemption_id'],
      reward['redeemed_at'],
    ].any((value) => _text(value).isNotEmpty);
  }

  int _getRewardCount(
      List<Map<String, dynamic>> enrolments, {
        required bool earnedOnly,
      }) {
    final ids = <String>{};

    for (final enrolment in enrolments) {
      for (final progress in _asMapList(enrolment['tasks'])) {
        for (final reward in _asMapList(progress['rewards'])) {
          final id = _text(reward['reward_id']);
          if (id.isEmpty) continue;

          final submitted = _hasSubmittedRedemption(reward);
          final status = _text(reward['status']).toLowerCase();

          if (earnedOnly ? status == 'earned' && !submitted : submitted) {
            ids.add(id);
          }
        }
      }
    }

    return ids.length;
  }

  List<Map<String, dynamic>> _actionableTasks(
      Map<String, dynamic> enrolment,
      ) {
    final campaignStatus = _text(enrolment['campaign_status']).toLowerCase();

    if (campaignStatus.isNotEmpty &&
        campaignStatus != 'active' &&
        campaignStatus != 'paused') {
      return [];
    }

    return _asMapList(enrolment['tasks']).where((progress) {
      final task = _asMap(progress['task']);
      final target = _intValue(task['target_count']);
      final cycleStatus = _text(progress['cycle_status']).toLowerCase();
      final count = _intValue(
        progress['cycle_progress_count'] ?? progress['progress_count'],
      );

      if (target < 1 || count >= target) return false;

      if (cycleStatus.isNotEmpty) {
        return cycleStatus == 'started' || cycleStatus == 'available';
      }

      // Older enrolment responses may only have a completion timestamp.
      return _text(progress['completed_at']).isEmpty;
    }).toList();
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

  Future<void> _openCampaignProgress(Map<String, dynamic> enrolment) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CampaignProgressScreen(
          enrolment: enrolment,
          referralCode: _referralCode,
        ),
      ),
    );

    if (mounted) await _refresh();
  }

  Future<void> _openEarnedRewards() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const EarnedRewardsScreen(),
      ),
    );

    if (mounted) await _refresh();
  }

  Future<void> _openRewardHistory(
      List<Map<String, dynamic>> enrolments,
      ) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RewardHistoryScreen(enrolments: enrolments),
      ),
    );

    if (mounted) await _refresh();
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

      final enrolmentsResponse = _asMap(refreshedData['enrolments']);
      final enrolments = _asMapList(enrolmentsResponse['enrolments']);
      Map<String, dynamic>? joinedEnrolment;

      for (final item in enrolments) {
        if (_text(item['campaign_code']) == campaignCode) {
          joinedEnrolment = item;
          break;
        }
      }

      if (joinedEnrolment == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'You joined the reward offer, but your progress could not be '
                  'loaded. Please refresh and try again.',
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

  void _scrollToTasks() {
    final sectionContext = _tasksSectionKey.currentContext;
    if (sectionContext == null) return;

    Scrollable.ensureVisible(
      sectionContext,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
      alignment: 0.05,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _ink,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Rewards',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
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
          if (snapshot.connectionState == ConnectionState.waiting &&
              !snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return _buildErrorState();
          }

          final data = snapshot.data ?? {};
          final campaignsResponse = _asMap(data['campaigns']);
          final enrolmentsResponse = _asMap(data['enrolments']);
          final campaigns = _asMapList(campaignsResponse['campaigns']);
          final enrolments = _asMapList(enrolmentsResponse['enrolments']);

          final joinedCodes = enrolments
              .map((enrolment) => _text(enrolment['campaign_code']))
              .where((code) => code.isNotEmpty)
              .toSet();

          final offers = campaigns.where((campaign) {
            final code = _text(campaign['code']);
            return code.isEmpty || !joinedCodes.contains(code);
          }).toList();

          final inProgress = <
              ({
              Map<String, dynamic> enrolment,
              List<Map<String, dynamic>> tasks,
              })
          >[];
          final otherJoined = <Map<String, dynamic>>[];

          for (final enrolment in enrolments) {
            final tasks = _actionableTasks(enrolment);

            if (tasks.isEmpty) {
              otherJoined.add(enrolment);
            } else {
              inProgress.add((enrolment: enrolment, tasks: tasks));
            }
          }

          final earnedCount = _getRewardCount(enrolments, earnedOnly: true);
          final historyCount = _getRewardCount(enrolments, earnedOnly: false);
          final hasCampaignInProgress = inProgress.isNotEmpty;
          final hasTasksBelow = hasCampaignInProgress || offers.isNotEmpty;

          return RefreshIndicator(
            onRefresh: _refresh,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 70),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildEarnedCard(
                        earnedCount: earnedCount,
                        hasTasksBelow: hasTasksBelow,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        key: _tasksSectionKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            if (hasCampaignInProgress) ...[
                              _sectionTitle('In progress'),
                              const SizedBox(height: 10),
                              for (final item in inProgress)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: _buildProgressCard(
                                    item.enrolment,
                                    item.tasks,
                                  ),
                                ),
                            ],
                            if (offers.isNotEmpty || !hasCampaignInProgress) ...[
                              if (hasCampaignInProgress)
                                const SizedBox(height: 12),
                              _sectionTitle(
                                hasCampaignInProgress
                                    ? 'More ways to earn'
                                    : 'Available offers',
                              ),
                              const SizedBox(height: 10),
                              if (offers.isEmpty)
                                _buildEmptyCard()
                              else
                                for (final campaign in offers)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: _buildOfferCard(campaign),
                                  ),
                            ],
                          ],
                        ),
                      ),
                      if (otherJoined.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        _buildJoinedCampaigns(otherJoined),
                      ],
                      const SizedBox(height: 12),
                      _buildHistoryLink(enrolments, historyCount),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEarnedCard({
    required int earnedCount,
    required bool hasTasksBelow,
  }) {
    final hasEarnedRewards = earnedCount > 0;
    final rewardLabel = earnedCount == 1 ? 'reward' : 'rewards';

    return DecoratedBox(
      decoration: BoxDecoration(
        color: _forest,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.card_giftcard_rounded,
                  color: Colors.white,
                  size: 38,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Earned rewards',
                        style: TextStyle(
                          color: _mint,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        hasEarnedRewards ? 'Congrats!' : 'No reward to redeem yet',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          height: 1.15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      if (hasEarnedRewards) ...[
                        const SizedBox(height: 10),
                        Semantics(
                          label: '$earnedCount $rewardLabel ready to redeem',
                          excludeSemantics: true,
                          child: Wrap(
                            spacing: 9,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              DecoratedBox(
                                decoration: const ShapeDecoration(
                                  color: _lime,
                                  shape: StadiumBorder(),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 11,
                                    vertical: 5,
                                  ),
                                  child: Text.rich(
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text: '$earnedCount',
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                        TextSpan(text: ' $rewardLabel'),
                                      ],
                                    ),
                                    style: const TextStyle(
                                      color: _forest,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                              const Text(
                                'ready to redeem',
                                style: TextStyle(
                                  color: _mint,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            if (hasEarnedRewards || hasTasksBelow) ...[
              const SizedBox(height: 16),
              FilledButton(
                onPressed: hasEarnedRewards
                    ? _openEarnedRewards
                    : _scrollToTasks,
                style: FilledButton.styleFrom(
                  foregroundColor: _forest,
                  backgroundColor: _lime,
                  minimumSize: const Size(0, 46),
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  hasEarnedRewards
                      ? 'View earned rewards'
                      : 'Complete tasks below',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildProgressCard(
      Map<String, dynamic> enrolment,
      List<Map<String, dynamic>> tasks,
      ) {
    return _surface(
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _textOr(enrolment['campaign_name'], 'Joined campaign'),
              style: const TextStyle(
                color: _ink,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            for (final progress in tasks) ...[
              const SizedBox(height: 12),
              _buildTaskProgress(progress),
            ],
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => _openCampaignProgress(enrolment),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _green,
                  side: const BorderSide(color: _green),
                  minimumSize: const Size(0, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(fontWeight: FontWeight.w800),
                ),
                child: const Text('View progress'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskProgress(Map<String, dynamic> progress) {
    final task = _asMap(progress['task']);
    final target = _intValue(task['target_count']);
    final count = _intValue(
      progress['cycle_progress_count'] ?? progress['progress_count'],
    ).clamp(0, target).toInt();
    final remaining = target - count;
    final isReferral = _text(task['type']) == 'referrals';
    final remainingNote = switch (_text(task['type'])) {
      'save_media' => 'Save $remaining more ${remaining == 1 ? 'status' : 'statuses'}',
      'referrals' => '$remaining more qualifying ${remaining == 1 ? 'referral' : 'referrals'} needed',
      _ => '$remaining more to complete',
    };
    final countText = isReferral ? '$count of $target referred' : (
        _text(task['type']) == 'save_media'
            ? '$count of $target saved'
            : '$count of $target completed'
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _iconTile(
          isReferral ? Icons.people_alt_rounded : Icons.bookmark_outline,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _textOr(task['title'], 'Complete task'),
                style: const TextStyle(
                  color: _ink,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(remainingNote, style: const TextStyle(color: _muted)),
              const SizedBox(height: 8),
              Text(
                countText,
                style: const TextStyle(color: _muted, fontSize: 13),
              ),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(99),
                child: LinearProgressIndicator(
                  value: count / target,
                  minHeight: 7,
                  backgroundColor: _mint,
                  color: _green,
                  semanticsLabel: 'Task progress',
                  semanticsValue: countText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOfferCard(Map<String, dynamic> campaign) {
    final name = _textOr(campaign['name'], 'Reward offer');
    final description = _text(campaign['description']);
    final code = _text(campaign['code']);
    final tasks = _asMapList(campaign['tasks']);
    final isJoining = _joiningCampaignCode == code;
    final hasReferralTask =
    tasks.any((task) => _text(task['type']) == 'referrals');

    return _surface(
      Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _iconTile(
                  hasReferralTask
                      ? Icons.people_alt_rounded
                      : Icons.bookmark_outline,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          color: _ink,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      if (description.isNotEmpty) ...[
                        const SizedBox(height: 5),
                        Text(
                          description,
                          style: const TextStyle(color: _muted, height: 1.35, fontWeight: FontWeight.w600 ),
                        ),
                      ],
                      if (tasks.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        for (final task in tasks)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 3),
                            child: Text(
                              _offerTaskSummary(task),
                              style: const TextStyle(color: _muted, height: 1.35),
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: code.isEmpty || _joiningCampaignCode != null
                  ? null
                  : () => _joinCampaign(code),
              style: FilledButton.styleFrom(
                backgroundColor: _green,
                foregroundColor: Colors.white,
                minimumSize: const Size(0, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.w800),
              ),
              child: isJoining
                  ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  semanticsLabel: 'Joining campaign',
                ),
              )
                  : const Text('Start earning'),
            ),
          ],
        ),
      ),
    );
  }

  String _offerTaskSummary(Map<String, dynamic> task) {
    final title = _textOr(task['title'], 'Complete task');
    return 'Target: $title';
  }

  Widget _buildJoinedCampaigns(List<Map<String, dynamic>> enrolments) {
    return _surface(
      ExpansionTile(
        key: const PageStorageKey<String>('rewards-joined-campaigns'),
        tilePadding: const EdgeInsets.symmetric(horizontal: 16),
        shape: const Border(),
        collapsedShape: const Border(),
        leading: const Icon(Icons.bookmark_outline, color: _green),
        title: const Text(
          'Joined campaigns',
          style: TextStyle(color: _ink, fontWeight: FontWeight.w800),
        ),
        children: [
          for (final enrolment in enrolments)
            ListTile(
              title: Text(
                _textOr(enrolment['campaign_name'], 'Joined campaign'), style: TextStyle(color: Colors.black, fontWeight: FontWeight.w800),
              ),
              subtitle: const Text('View progress and task details'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _openCampaignProgress(enrolment),
            ),
        ],
      ),
    );
  }

  Widget _buildHistoryLink(
      List<Map<String, dynamic>> enrolments,
      int historyCount,
      ) {
    final label = historyCount == 1 ? 'redemption' : 'redemptions';

    return _surface(
      ListTile(
        leading: const Icon(Icons.history_rounded, color: _green),
        title: const Text(
          'Reward history',
          style: TextStyle(color: _ink, fontWeight: FontWeight.w800),
        ),
        subtitle: Text(
          historyCount == 0
              ? 'See delivery updates after you redeem.'
              : '$historyCount $label · View delivery status',
          style: const TextStyle(color: _muted),
        ),
        trailing: const Icon(Icons.chevron_right_rounded, color: _green),
        onTap: () => _openRewardHistory(enrolments),
      ),
    );
  }

  Widget _buildEmptyCard() {
    return _surface(
      const ListTile(
        leading: Icon(Icons.card_giftcard_rounded, color: _green),
        title: Text('No offers available right now'),
        subtitle: Text('New offers will appear here when they open.'),
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 70),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_rounded, size: 46, color: _green),
              const SizedBox(height: 18),
              const Text(
                'Rewards temporarily unavailable',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: _ink,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'We couldn’t load your rewards. Check your internet '
                    'connection or try again shortly.',
                textAlign: TextAlign.center,
                style: TextStyle(color: _muted, height: 1.45),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _refresh,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Try again'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text('Go back'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Semantics(
      header: true,
      child: Text(
        title,
        style: const TextStyle(
          color: _ink,
          fontSize: 21,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Widget _surface(Widget child) {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: _border),
      ),
      clipBehavior: Clip.antiAlias,
      child: child,
    );
  }

  Widget _iconTile(IconData icon) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _mint,
        borderRadius: BorderRadius.circular(12),
      ),
      child: SizedBox(
        width: 42,
        height: 42,
        child: Icon(icon, color: _green, size: 23),
      ),
    );
  }
}
