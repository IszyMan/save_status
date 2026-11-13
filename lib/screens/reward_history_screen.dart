import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class RewardHistoryScreen extends StatelessWidget {
  final List<Map<String, dynamic>> enrolments;

  const RewardHistoryScreen({
    super.key,
    required this.enrolments,
  });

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

  dynamic _redeemedAt(Map<String, dynamic> reward) {
    final redemption = _asMap(reward['redemption']);

    for (final value in [
      redemption['submitted_at'],
      redemption['redeemed_at'],
      redemption['created_at'],
      reward['redeemed_at'],
    ]) {
      if (_hasValue(value)) return value;
    }

    return null;
  }

  DateTime? _parseApiDate(dynamic value) {
    if (!_hasValue(value)) return null;

    final normalized =
    value.toString().trim().replaceFirst(' ', 'T');

    final hasZone = RegExp(
      r'(Z|[+-]\d{2}:?\d{2})$',
      caseSensitive: false,
    ).hasMatch(normalized);

    // Matches the timezone assumption in Campaign Progress.
    return DateTime.tryParse(
      hasZone ? normalized : '$normalized+01:00',
    )?.toLocal();
  }

  DateTime? _historyDate(Map<String, dynamic> reward) {
    return _parseApiDate(_redeemedAt(reward)) ??
        _parseApiDate(reward['earned_at']);
  }

  int _compareRewards(
      Map<String, dynamic> a,
      Map<String, dynamic> b,
      ) {
    final aDate = _historyDate(a);
    final bDate = _historyDate(b);

    if (aDate == null && bDate == null) return 0;
    if (aDate == null) return 1;
    if (bDate == null) return -1;

    return bDate.compareTo(aDate);
  }

  List<Map<String, dynamic>> _getRewardGroups() {
    final grouped = <String, Map<String, dynamic>>{};
    final seenIds = <String>{};

    for (final enrolment in enrolments) {
      final campaignName =
          enrolment['campaign_name']?.toString() ??
              'Rewards campaign';

      final campaignCode =
          enrolment['campaign_code']?.toString() ??
              campaignName;

      for (final progress in _asMapList(enrolment['tasks'])) {
        final task = _asMap(progress['task']);

        final taskTitle =
            task['title']?.toString() ?? 'Completed task';

        final taskId =
            task['id']?.toString() ??
                progress['task_id']?.toString() ??
                taskTitle;

        final groupKey = '$campaignCode::$taskId';

        for (final reward in _asMapList(progress['rewards'])) {
          final rewardId =
              reward['reward_id']?.toString().trim() ?? '';

          if (rewardId.isEmpty ||
              !_hasSubmittedRedemption(reward) ||
              !seenIds.add(rewardId)) {
            continue;
          }

          final group = grouped.putIfAbsent(
            groupKey,
                () => {
              'task_title': taskTitle,
              'campaign_name': campaignName,
              'rewards': <Map<String, dynamic>>[],
            },
          );

          final groupRewards =
          group['rewards'] as List<Map<String, dynamic>>;

          groupRewards.add({
            ...reward,
            'task_title': taskTitle,
            'campaign_name': campaignName,
          });
        }
      }
    }

    final groups = grouped.values.toList();

    for (final group in groups) {
      final rewards =
      group['rewards'] as List<Map<String, dynamic>>;

      rewards.sort(_compareRewards);
    }

    groups.sort((a, b) {
      final aRewards =
      a['rewards'] as List<Map<String, dynamic>>;

      final bRewards =
      b['rewards'] as List<Map<String, dynamic>>;

      return _compareRewards(
        aRewards.first,
        bRewards.first,
      );
    });

    return groups;
  }

  String _networkName(String network) {
    final value = network.trim().toLowerCase();

    if (value.isEmpty) return '';
    if (value == 'mtn') return 'MTN';

    return '${value[0].toUpperCase()}${value.substring(1)}';
  }

  String _rewardName(Map<String, dynamic> reward) {
    final redemption = _asMap(reward['redemption']);
    final bundle = _asMap(redemption['bundle']);

    final network = _networkName(
      (redemption['network'] ?? bundle['network'] ?? '')
          .toString(),
    );

    final amount = double.tryParse(
      (bundle['data_amount_mb'] ?? '').toString(),
    );

    String name;

    if (amount != null && amount > 0) {
      if (amount >= 1000) {
        final gb = (amount / 1000)
            .toStringAsFixed(2)
            .replaceAll(RegExp(r'\.?0+$'), '');

        name = 'Data $gb GB';
      } else {
        name = 'Data ${amount.toStringAsFixed(0)}MB';
      }
    } else {
      name = (
          bundle['bundle_name'] ??
              bundle['name'] ??
              bundle['variation_name'] ??
              'Data reward'
      ).toString().trim();

      if (name.isEmpty) {
        name = 'Data reward';
      }
    }

    return network.isEmpty ? name : '$network $name';
  }

  String _formatDate(dynamic value) {
    final date = _parseApiDate(value);

    if (date == null) return 'Not available';

    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    final day = date.day.toString().padLeft(2, '0');
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');

    return '$day ${months[date.month - 1]} '
        '${date.year}, $hour:$minute';
  }

  String _rawStatus(Map<String, dynamic> reward) {
    final redemption = _asMap(reward['redemption']);

    final redemptionStatus =
        redemption['status']?.toString().trim() ?? '';

    if (redemptionStatus.isNotEmpty) {
      return redemptionStatus.toLowerCase();
    }

    final rewardStatus =
        reward['status']?.toString().trim().toLowerCase() ?? '';

    // A submitted redemption should no longer appear as Earned.
    if (rewardStatus.isEmpty || rewardStatus == 'earned') {
      return 'pending';
    }

    return rewardStatus;
  }

  String _formatStatus(String value) {
    final status = value.trim().toLowerCase();

    switch (status) {
      case 'pending':
        return 'Pending';
      case 'processing':
        return 'Processing';
      case 'review':
      case 'under_review':
        return 'Under Review';
      case 'delivered':
        return 'Delivered';
      case 'failed':
        return 'Failed';
      case 'rejected':
        return 'Rejected';
      default:
        if (status.isEmpty) return 'Unknown';

        return status
            .split('_')
            .map(
              (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
            .join(' ');
    }
  }

  Color _statusColor(String status) {
    switch (status.trim().toLowerCase()) {
      case 'delivered':
        return const Color(0xFF128C7E);
      case 'pending':
      case 'processing':
        return const Color(0xFFE69A16);
      case 'review':
      case 'under_review':
        return const Color(0xFF7B2FF7);
      case 'failed':
      case 'rejected':
        return const Color(0xFFC62828);
      default:
        return AppColors.textSecondary;
    }
  }

  Widget _buildInformationRow(
      String label,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRewardCard(
      BuildContext context,
      Map<String, dynamic> reward,
      ) {
    final redemption = _asMap(reward['redemption']);
    final bundle = _asMap(redemption['bundle']);

    final rewardName = _rewardName(reward);
    final rawStatus = _rawStatus(reward);
    final status = _formatStatus(rawStatus);

    final redeemedAt = _redeemedAt(reward);

    final deliveredAt =
        reward['delivered_at'] ?? redemption['delivered_at'];

    final phoneNumber = (
        redemption['phone_number'] ??
            redemption['phone'] ??
            ''
    ).toString().trim();

    final network = _networkName(
      (redemption['network'] ?? bundle['network'] ?? '')
          .toString(),
    );

    return Card(
      key: ValueKey(reward['reward_id']),
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 4,
          ),
          childrenPadding: const EdgeInsets.fromLTRB(
            16,
            0,
            16,
            16,
          ),
          leading: const CircleAvatar(
            radius: 19,
            backgroundColor: Color(0xFFE1F5EF),
            child: Icon(
              Icons.card_giftcard_rounded,
              color: Color(0xFF128C7E),
              size: 20,
            ),
          ),
          title: Text(
            rewardName,
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 14,
            ),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(
              status,
              style: TextStyle(
                color: _statusColor(rawStatus),
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
          children: [
            const Divider(height: 20),
            const SizedBox(
              width: double.infinity,
              child: Text(
                'Information',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(height: 14),
            _buildInformationRow(
              'Campaign',
              reward['campaign_name']?.toString() ??
                  'Rewards campaign',
            ),
            _buildInformationRow(
              'Task',
              reward['task_title']?.toString() ??
                  'Completed task',
            ),
            _buildInformationRow(
              'Reward',
              rewardName,
            ),
            _buildInformationRow(
              'Date earned',
              _formatDate(reward['earned_at']),
            ),
            _buildInformationRow(
              'Date redeemed',
              _formatDate(redeemedAt),
            ),
            if (_hasValue(deliveredAt))
              _buildInformationRow(
                'Date delivered',
                _formatDate(deliveredAt),
              ),
            if (phoneNumber.isNotEmpty)
              _buildInformationRow(
                'Phone number',
                phoneNumber,
              ),
            if (network.isNotEmpty)
              _buildInformationRow(
                'Network',
                network,
              ),
            _buildInformationRow(
              'Status',
              status,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskContainer(
      BuildContext context,
      Map<String, dynamic> group,
      ) {
    final rewards = _asMapList(group['rewards']);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              group['task_title']?.toString() ?? 'Completed task',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              group['campaign_name']?.toString() ??
                  'Rewards campaign',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),
            ...rewards.map(
                  (reward) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _buildRewardCard(
                  context,
                  reward,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 50),
      child: Column(
        children: [
          Icon(
            Icons.history_rounded,
            size: 52,
            color: AppColors.textSecondary,
          ),
          SizedBox(height: 14),
          Text(
            'No reward history yet',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Rewards you redeem from campaigns will appear here.',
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

  @override
  Widget build(BuildContext context) {
    final groups = _getRewardGroups();

    final totalRewards = groups.fold<int>(
      0,
          (total, group) =>
      total + _asMapList(group['rewards']).length,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reward History'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 48),
        children: [
          const Text(
            'Reward History',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Your submitted redemptions and their delivery status.',
            style: TextStyle(
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          if (groups.isEmpty)
            _buildEmptyState()
          else ...[
            Text(
              '$totalRewards '
                  '${totalRewards == 1 ? 'redemption' : 'redemptions'}',
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            ...groups.map(
                  (group) => _buildTaskContainer(
                context,
                group,
              ),
            ),
          ],
        ],
      ),
    );
  }
}