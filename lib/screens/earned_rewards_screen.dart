import 'package:flutter/material.dart';

import '../services/rewards_api_service.dart';
import 'reward_history_screen.dart';
import 'reward_redemption_screen.dart';
import '../services/reward_notification_service.dart';

class EarnedRewardsScreen extends StatefulWidget {
  const EarnedRewardsScreen({super.key});

  @override
  State<EarnedRewardsScreen> createState() => _EarnedRewardsScreenState();
}

class _EarnedRewardsScreenState extends State<EarnedRewardsScreen> {
  static const _background = Color(0xFFF8FCF9);
  static const _ink = Color(0xFF192F28);
  static const _muted = Color(0xFF465E56);
  static const _green = Color(0xFF0B5945);
  static const _olive = Color(0xFF39532B);
  static const _lemon = Color(0xFFD4F58F);
  static const _lemonSurface = Color(0xFFF0FAD8);
  static const _lemonBorder = Color(0xFFE1EDC2);
  static const _border = Color(0xFFE2EAE4);

  final RewardsApiService _api = RewardsApiService();

  List<Map<String, dynamic>> _rewards = [];
  bool _loading = true;
  bool _refreshing = false;
  bool _openingHistory = false;
  String? _error;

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

  Map<String, dynamic> _asMap(dynamic value) {
    return value is Map ? Map<String, dynamic>.from(value) : {};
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

    // Timezone-less API timestamps use Africa/Lagos.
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
          final rewardId = reward['reward_id']?.toString().trim() ?? '';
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
            enrolment['campaign_name']?.toString() ?? 'Reward offer',
            'task_title': task['title']?.toString() ?? 'Completed task',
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

      // Synchronize the shared reward notification count
      // with the current server response.
      RewardNotificationService.instance
          .updateRedeemableCount(
        response['redeemable_rewards_count'] ??
            rewards.length,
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

  Future<void> _openRedemption(Map<String, dynamic> reward) async {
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

  Future<void> _openRewardHistory() async {
    if (_openingHistory) return;

    setState(() {
      _openingHistory = true;
    });

    try {
      final response = await _api.getEnrolments();
      final enrolments = _asMapList(response['enrolments']);

      if (!mounted) return;

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => RewardHistoryScreen(enrolments: enrolments),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _ink,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Earned rewards',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh rewards',
            onPressed: _refreshing ? null : _refresh,
            icon: _refreshing
                ? _spinner('Refreshing rewards')
                : const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: _border),
        ),
      ),
      body: SafeArea(
        top: false,
        child: _loading
            ? const Center(
          child: CircularProgressIndicator(color: _green),
        )
            : RefreshIndicator(
          color: _green,
          onRefresh: _refresh,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 48),
            children: [
              if (_error != null) ...[
                _buildError(),
                const SizedBox(height: 14),
              ],
              if (_rewards.isNotEmpty) ...[
                _buildSummary(_rewards.length),
                const SizedBox(height: 14),
                for (final reward in _rewards)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildRewardCard(reward),
                  ),
              ] else if (_error == null) ...[
                _buildEmptyState(),
                const SizedBox(height: 14),
              ],
              _buildHistoryRow(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummary(int count) {
    return _panel(
      color: _lemonSurface,
      border: _lemonBorder,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good job! You have $count ${count == 1 ? 'reward' : 'rewards'} ready to redeem',
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Choose a reward and redeem your data.',
                  style: TextStyle(color: _olive, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          _giftBadge(),
        ],
      ),
    );
  }

  Widget _buildRewardCard(Map<String, dynamic> reward) {
    final bundles = _asMapList(reward['bundles']);
    final canClaim = !_refreshing && _error == null && bundles.isNotEmpty;

    return _panel(
      key: ValueKey(reward['reward_id']),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _iconTile(Icons.card_giftcard_rounded),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reward['task_title']?.toString() ?? 'Completed task',
                      style: const TextStyle(
                        color: _ink,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      reward['campaign_name']?.toString() ?? 'Reward offer',
                      style: const TextStyle(color: _muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFDEF1E6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Earned',
                  style: TextStyle(
                    color: _green,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          FilledButton(
            onPressed: canClaim ? () => _openRedemption(reward) : null,
            style: FilledButton.styleFrom(
              backgroundColor: _lemon,
              foregroundColor: _ink,
              minimumSize: const Size(0, 46),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(11),
              ),
              textStyle: const TextStyle(fontWeight: FontWeight.w800),
            ),
            child: const Text('Select network'),
          ),
          if (bundles.isEmpty) ...[
            const SizedBox(height: 8),
            const Text(
              'No data bundles are available right now. Please try again later.',
              style: TextStyle(color: _muted, fontSize: 12, height: 1.4),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildHistoryRow() {
    return Material(
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: _border),
      ),
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 4,
        ),
        onTap: _openingHistory ? null : _openRewardHistory,
        leading: _iconTile(Icons.history_rounded),
        title: const Text(
          'Reward history',
          style: TextStyle(color: _ink, fontWeight: FontWeight.w800),
        ),
        subtitle: const Text(
          'Track your submitted redemptions.',
          style: TextStyle(color: _muted, fontSize: 12),
        ),
        trailing: _openingHistory
            ? _spinner('Opening reward history')
            : const Icon(Icons.chevron_right_rounded, color: _green),
      ),
    );
  }

  Widget _buildEmptyState() {
    return _panel(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
      child: Column(
        children: [
          _giftBadge(large: true),
          const SizedBox(height: 16),
          const Text(
            'No rewards to redeem yet',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _ink,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Complete campaign tasks to earn mobile data.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _muted, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return _panel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Could not refresh your rewards.',
            style: TextStyle(color: _ink, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(_error!, style: const TextStyle(color: _muted)),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: _refreshing ? null : _refresh,
            style: OutlinedButton.styleFrom(foregroundColor: _green),
            child: const Text('Try again'),
          ),
        ],
      ),
    );
  }

  Widget _giftBadge({bool large = false}) {
    return CircleAvatar(
      radius: large ? 39 : 29,
      backgroundColor: large ? _lemonSurface : const Color(0xFFE1F2B8),
      child: CircleAvatar(
        radius: large ? 27 : 20,
        backgroundColor: _lemon,
        child: Icon(
          Icons.card_giftcard_rounded,
          color: _olive,
          size: large ? 28 : 22,
        ),
      ),
    );
  }

  Widget _iconTile(IconData icon) {
    return Container(
      width: 39,
      height: 39,
      decoration: BoxDecoration(
        color: _lemonSurface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: _olive, size: 21),
    );
  }

  Widget _spinner(String label) {
    return SizedBox.square(
      dimension: 20,
      child: CircularProgressIndicator(
        color: _green,
        strokeWidth: 2,
        semanticsLabel: label,
      ),
    );
  }

  Widget _panel({
    Key? key,
    required Widget child,
    Color color = Colors.white,
    Color border = _border,
    EdgeInsets padding = const EdgeInsets.all(14),
  }) {
    return Container(
      key: key,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: border),
      ),
      child: child,
    );
  }
}