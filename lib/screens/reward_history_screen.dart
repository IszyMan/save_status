import 'package:flutter/material.dart';

class RewardHistoryScreen extends StatelessWidget {
  const RewardHistoryScreen({
    super.key,
    required this.enrolments,
  });

  final List<Map<String, dynamic>> enrolments;

  static const _background = Color(0xFFF8FCF9);
  static const _ink = Color(0xFF192F28);
  static const _muted = Color(0xFF465E56);
  static const _green = Color(0xFF0B5945);
  static const _olive = Color(0xFF39532B);
  static const _lemon = Color(0xFFD4F58F);
  static const _lemonSurface = Color(0xFFF0FAD8);
  static const _lemonBorder = Color(0xFFE1EDC2);
  static const _border = Color(0xFFE2EAE4);

  static const _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  List<Map<String, dynamic>> _maps(Object? value) {
    if (value is! List) return [];
    return value.whereType<Map>().map(Map<String, dynamic>.from).toList();
  }

  Map<String, dynamic> _map(Object? value) {
    return value is Map ? Map<String, dynamic>.from(value) : {};
  }

  String _text(Object? value) => value?.toString().trim() ?? '';

  bool _hasSubmittedRedemption(Map<String, dynamic> reward) {
    final redemption = _map(reward['redemption']);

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

  Object? _redeemedAt(Map<String, dynamic> reward) {
    final redemption = _map(reward['redemption']);

    for (final value in [
      redemption['submitted_at'],
      redemption['redeemed_at'],
      redemption['created_at'],
      reward['redeemed_at'],
    ]) {
      if (_text(value).isNotEmpty) return value;
    }
    return null;
  }

  DateTime? _parseDate(Object? value) {
    final date = _text(value).replaceFirst(' ', 'T');
    if (date.isEmpty) return null;

    // Timezone-less API timestamps use Africa/Lagos.
    final hasZone = RegExp(
      r'(Z|[+-]\d{2}:?\d{2})$',
      caseSensitive: false,
    ).hasMatch(date);

    return DateTime.tryParse(hasZone ? date : '$date+01:00')?.toLocal();
  }

  DateTime? _historyDate(Map<String, dynamic> reward) {
    return _parseDate(_redeemedAt(reward)) ?? _parseDate(reward['earned_at']);
  }

  int _compareRewards(Map<String, dynamic> a, Map<String, dynamic> b) {
    final aDate = _historyDate(a);
    final bDate = _historyDate(b);

    if (aDate == null) return bDate == null ? 0 : 1;
    if (bDate == null) return -1;

    return bDate.compareTo(aDate);
  }

  List<_RewardGroup> _getRewardGroups() {
    final groups = <(String, String), _RewardGroup>{};
    final seenIds = <String>{};

    for (final enrolment in enrolments) {
      final campaign = _text(enrolment['campaign_name'] ?? 'Rewards campaign');
      final campaignCode = _text(enrolment['campaign_code'] ?? campaign);

      for (final progress in _maps(enrolment['tasks'])) {
        final task = _map(progress['task']);
        final title = _text(task['title'] ?? 'Completed task');
        final taskId = _text(task['id'] ?? progress['task_id'] ?? title);

        for (final reward in _maps(progress['rewards'])) {
          final id = _text(reward['reward_id']);

          if (id.isEmpty ||
              !_hasSubmittedRedemption(reward) ||
              !seenIds.add(id)) {
            continue;
          }

          final group = groups.putIfAbsent(
            (campaignCode, taskId),
                () => _RewardGroup(title, campaign),
          );

          group.rewards.add(reward);
        }
      }
    }

    final result = groups.values.toList();

    for (final group in result) {
      group.rewards.sort(_compareRewards);
    }

    result.sort((a, b) => _compareRewards(a.rewards.first, b.rewards.first));

    return result;
  }

  String _networkName(Object? network) {
    final value = _text(network).toLowerCase();
    if (value.isEmpty) return '';
    if (value == 'mtn') return 'MTN';

    return '${value[0].toUpperCase()}${value.substring(1)}';
  }

  String _rewardName(Map<String, dynamic> bundle, String network) {
    final amount = double.tryParse(_text(bundle['data_amount_mb']));
    String name;

    if (amount != null && amount.isFinite && amount > 0) {
      if (amount >= 1000) {
        final gb = (amount / 1000)
            .toStringAsFixed(2)
            .replaceAll(RegExp(r'\.?0+$'), '');
        name = '$gb GB';
      } else {
        name = '${amount.toStringAsFixed(0)} MB';
      }
    } else {
      name = _text(
        bundle['bundle_name'] ??
            bundle['name'] ??
            bundle['variation_name'] ??
            'Data reward',
      );

      if (name.isEmpty) name = 'Data reward';
    }

    if (network.isEmpty ||
        name.toLowerCase() == network.toLowerCase() ||
        name.toLowerCase().startsWith('${network.toLowerCase()} ')) {
      return name;
    }

    return '$network $name';
  }

  String _formatDate(DateTime? date, {bool includeTime = false}) {
    if (date == null) return 'Not available';

    final day = date.day.toString().padLeft(2, '0');
    final label = '$day ${_months[date.month - 1]} ${date.year}';
    if (!includeTime) return label;

    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$label, $hour:$minute';
  }

  String _rawStatus(
      Map<String, dynamic> reward,
      Map<String, dynamic> redemption,
      ) {
    final redemptionStatus = _text(redemption['status']).toLowerCase();
    if (redemptionStatus.isNotEmpty) return redemptionStatus;

    final rewardStatus = _text(reward['status']).toLowerCase();

    return rewardStatus.isEmpty || rewardStatus == 'earned'
        ? 'pending'
        : rewardStatus;
  }

  String _statusLabel(String status) {
    if (status == 'review' || status == 'under_review') return 'Under review';

    final label = status
        .split('_')
        .where((word) => word.isNotEmpty)
        .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');

    return label.isEmpty ? 'Unknown' : label;
  }

  @override
  Widget build(BuildContext context) {
    final groups = _getRewardGroups();
    final total = groups.fold<int>(
      0,
          (count, group) => count + group.rewards.length,
    );

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _ink,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Reward history',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: _border),
        ),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 48),
          children: [
            if (groups.isEmpty)
              _emptyState()
            else ...[
              _summary(total),
              for (final group in groups) _groupSection(group),
            ],
          ],
        ),
      ),
    );
  }

  Widget _summary(int total) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _lemonSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _lemonBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$total ${total == 1 ? 'redemption' : 'redemptions'}',
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Track your data reward deliveries.',
                  style: TextStyle(color: _olive, height: 1.4),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          _historyIcon(),
        ],
      ),
    );
  }

  Widget _historyIcon({bool large = false}) {
    return CircleAvatar(
      radius: large ? 40 : 29,
      backgroundColor: large ? _lemonSurface : const Color(0xFFE1F2B8),
      child: CircleAvatar(
        radius: large ? 28 : 20,
        backgroundColor: _lemon,
        child: Icon(
          Icons.history_rounded,
          size: large ? 28 : 22,
          color: _olive,
        ),
      ),
    );
  }

  Widget _groupSection(_RewardGroup group) {
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final reward in group.rewards)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _rewardCard(group, reward),
            ),
        ],
      ),
    );
  }

  Widget _rewardCard(_RewardGroup group, Map<String, dynamic> reward) {
    final redemption = _map(reward['redemption']);
    final bundle = _map(redemption['bundle']);
    final network = _networkName(redemption['network'] ?? bundle['network']);
    final name = _rewardName(bundle, network);
    final status = _rawStatus(reward, redemption);
    final phone = _text(redemption['phone_number'] ?? redemption['phone']);
    final deliveredAt = reward['delivered_at'] ?? redemption['delivered_at'];
    final date = _historyDate(reward);

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: _border),
    );

    return Material(
      color: Colors.white,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        key: PageStorageKey<String>('reward-${_text(reward['reward_id'])}'),
        tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
        shape: const Border(),
        collapsedShape: const Border(),
        iconColor: _green,
        collapsedIconColor: _muted,
        leading: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: _lemonSurface,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(
            Icons.card_giftcard_rounded,
            size: 19,
            color: _olive,
          ),
        ),
        title: LayoutBuilder(
          builder: (context, constraints) {
            final title = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  group.campaign,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 16,
                    height: 1.25,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 8),
                Text(
                  name,
                  style: const TextStyle(
                    color: _green,
                    fontSize: 14,
                    height: 1.25,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            );

            final dateLabel = Text(
              _formatDate(date),
              style: const TextStyle(color: _muted, fontSize: 11),
            );

            final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;

            if (constraints.maxWidth < 215 || textScale > 1.2) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  title,
                  const SizedBox(height: 3),
                  dateLabel,
                  const SizedBox(height: 6),
                  _statusBadge(status),
                ],
              );
            }

            return Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      title,
                      const SizedBox(height: 3),
                      dateLabel,
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: constraints.maxWidth * 0.48,
                  ),
                  child: _statusBadge(status),
                ),
              ],
            );
          },
        ),
        children: [
          const Divider(color: _border),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Redemption details',
              style: TextStyle(
                color: _ink,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 10),
          _detail('Campaign', group.campaign),
          _detail('Reward', name),
          _detail('Task', group.title),
          _detail(
            'Date earned',
            _formatDate(_parseDate(reward['earned_at']), includeTime: true),
          ),
          _detail(
            'Date redeemed',
            _formatDate(_parseDate(_redeemedAt(reward)), includeTime: true),
          ),
          if (_text(deliveredAt).isNotEmpty)
            _detail(
              'Date delivered',
              _formatDate(_parseDate(deliveredAt), includeTime: true),
            ),
          if (phone.isNotEmpty) _detail('Phone number', phone),
          if (network.isNotEmpty) _detail('Network', network),
          _detail('Status', _statusLabel(status)),
        ],
      ),
    );
  }

  Widget _statusBadge(String status) {
    final (background, foreground, icon) = switch (status) {
      'delivered' => (
      const Color(0xFFDEF1E6),
      _green,
      Icons.check_rounded,
      ),
      'pending' || 'processing' || 'submitting' => (
      const Color(0xFFF2F8DF),
      _olive,
      Icons.schedule_rounded,
      ),
      'review' || 'under_review' => (
      const Color(0xFFFFF1D9),
      const Color(0xFF704812),
      Icons.info_outline,
      ),
      'failed' || 'rejected' || 'cancelled' => (
      const Color(0xFFFCE9E7),
      const Color(0xFF952820),
      Icons.error_outline,
      ),
      _ => (
      const Color(0xFFEEF2EF),
      _muted,
      Icons.info_outline,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: foreground),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              _statusLabel(status),
              style: TextStyle(
                color: foreground,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detail(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: const TextStyle(color: _muted, fontSize: 12),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: _ink,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Container(
      margin: const EdgeInsets.only(top: 18),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _border),
      ),
      child: Column(
        children: [
          _historyIcon(large: true),
          const SizedBox(height: 16),
          const Text(
            'No reward history yet',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: _ink,
              fontSize: 20,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Once you submit a redemption, you can track its delivery here.',
            textAlign: TextAlign.center,
            style: TextStyle(color: _muted, height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _RewardGroup {
  _RewardGroup(this.title, this.campaign);

  final String title;
  final String campaign;
  final List<Map<String, dynamic>> rewards = [];
}