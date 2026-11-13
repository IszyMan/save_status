import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../services/rewards_api_service.dart';
import '../theme/app_theme.dart';
import 'reward_redemption_screen.dart';

class CampaignProgressScreen extends StatefulWidget {
  final Map<String, dynamic> enrolment;
  final String? referralCode;

  const CampaignProgressScreen({
    super.key,
    required this.enrolment,
    this.referralCode,
  });

  @override
  State<CampaignProgressScreen> createState() =>
      _CampaignProgressScreenState();
}

class _CampaignProgressScreenState extends State<CampaignProgressScreen>
    with WidgetsBindingObserver {
  final RewardsApiService _api = RewardsApiService();

  late Map<String, dynamic> _enrolment;

  Timer? _cooldownTimer;
  bool _refreshing = false;

  DateTime _currentTime = DateTime.now();

  @override
  void initState() {
    super.initState();

    _enrolment = Map<String, dynamic>.from(widget.enrolment);

    WidgetsBinding.instance.addObserver(this);

    _startCooldownTimer();
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();

    WidgetsBinding.instance.removeObserver(this);

    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      _updateCurrentTime();
      _refreshEnrolment();
    }
  }

  void _startCooldownTimer() {
    _cooldownTimer?.cancel();

    _cooldownTimer = Timer.periodic(
      const Duration(seconds: 30),
          (_) => _updateCurrentTime(),
    );
  }

  void _updateCurrentTime() {
    if (!mounted) return;

    setState(() {
      _currentTime = DateTime.now();
    });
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

  int _intValue(dynamic value) {
    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  double _progress(int current, int target) {
    if (target <= 0) return 0;

    return (current / target).clamp(0.0, 1.0).toDouble();
  }

  // Preserves the existing assumption that timezone-less
  // Laravel timestamps use Africa/Lagos (UTC+1).
  DateTime? _parseApiDate(dynamic value) {
    if (value == null || value.toString().trim().isEmpty) {
      return null;
    }

    final normalized = value.toString().trim().replaceFirst(' ', 'T');

    final hasZone = RegExp(
      r'(Z|[+-]\d{2}:?\d{2})$',
      caseSensitive: false,
    ).hasMatch(normalized);

    return DateTime.tryParse(
      hasZone ? normalized : '$normalized+01:00',
    )?.toLocal();
  }

  String _remainingText(DateTime availableAt) {
    final remaining = availableAt.difference(_currentTime);

    if (remaining <= Duration.zero) {
      return 'Available now';
    }

    if (remaining < const Duration(hours: 1)) {
      return 'Less than 1 hour left';
    }

    final hours = (
        remaining.inMicroseconds /
            const Duration(hours: 1).inMicroseconds
    ).ceil();

    return '$hours ${hours == 1 ? 'hour' : 'hours'} left';
  }

  String _referralExplanation(int requiredUniqueSaves) {
    if (requiredUniqueSaves <= 0) {
      return 'Share your referral link. Each new user must meet '
          'this offer’s referral requirements to count towards your task.';
    }

    final statusWord =
    requiredUniqueSaves == 1 ? 'status' : 'statuses';

    return 'Share your referral link. Each new user must save '
        '$requiredUniqueSaves unique $statusWord '
        'to count towards your task.';
  }

  String get _referralLink {
    final code = Uri.encodeComponent(
      widget.referralCode?.trim() ?? '',
    );

    return 'https://play.google.com/store/apps/details'
        '?id=com.iszyman.statusly'
        '&referrer=referral_code%3D$code';
  }

  bool get _hasReferralCode =>
      widget.referralCode != null &&
          widget.referralCode!.trim().isNotEmpty;

  Future<void> _copyReferralLink() async {
    if (!_hasReferralCode) return;

    await Clipboard.setData(
      ClipboardData(text: _referralLink),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Referral link copied.'),
      ),
    );
  }

  Future<void> _shareReferralLink() async {
    if (!_hasReferralCode) return;

    await SharePlus.instance.share(
      ShareParams(
        title: 'Join me on Statusly',
        text: 'Save WhatsApp statuses with Statusly!\n\n'
            'Download the app using my referral link:\n'
            '$_referralLink',
      ),
    );
  }

  Future<void> _openRedemption({
    required Map<String, dynamic> reward,
    required List<Map<String, dynamic>> bundles,
  }) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RewardRedemptionScreen(
          reward: reward,
          bundles: bundles,
        ),
      ),
    );

    if (mounted) {
      await _refreshEnrolment();
    }
  }

  Future<void> _refreshEnrolment() async {
    if (!mounted || _refreshing) return;

    setState(() {
      _refreshing = true;
      _currentTime = DateTime.now();
    });

    try {
      final response = await _api.getEnrolments();

      final data = Map<String, dynamic>.from(response);
      final enrolments = _asMapList(data['enrolments']);

      final campaignCode =
      _enrolment['campaign_code']?.toString();

      for (final item in enrolments) {
        if (item['campaign_code']?.toString() == campaignCode) {
          if (!mounted) return;

          setState(() {
            _enrolment = item;
            _currentTime = DateTime.now();
          });

          return;
        }
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Your reward offer progress was not found in '
                'the latest response.',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not refresh your progress: '
                '${error.toString().replaceFirst('Exception: ', '')}',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _refreshing = false;
          _currentTime = DateTime.now();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final name =
        _enrolment['campaign_name']?.toString() ?? 'Reward offer';

    final status =
        _enrolment['campaign_status']?.toString() ?? 'active';

    final tasks = _asMapList(_enrolment['tasks']);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your progress'),
        actions: [
          IconButton(
            tooltip: 'Refresh progress',
            onPressed: _refreshing ? null : _refreshEnrolment,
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
      body: RefreshIndicator(
        onRefresh: _refreshEnrolment,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 48),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.emoji_events_rounded,
                      size: 38,
                      color: Color(0xFF7B2FF7),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Offer status: ${status.replaceAll('_', ' ')}',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Your tasks',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            if (tasks.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(18),
                  child: Text(
                    'No task progress is available yet.',
                  ),
                ),
              )
            else
              ...tasks.map(_buildTaskCard),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCard(Map<String, dynamic> progress) {
    final task = _asMap(progress['task']);

    final title = task['title']?.toString() ?? 'Task';
    final description = task['description']?.toString() ?? '';

    final taskType =
        task['type']?.toString().trim().toLowerCase() ?? '';

    final isReferralTask = taskType == 'referrals';

    // Read this participant's qualification rules from the API.
    // Do not substitute a hardcoded save requirement.
    final qualificationRules = _asMap(
      task['qualification_rules'],
    );

    final requiredUniqueSaves = _intValue(
      qualificationRules['required_unique_saves'],
    );

    final target = _intValue(task['target_count']);

    final hasCycle =
        progress['cycle_number'] != null ||
            progress['cycle_progress_count'] != null;

    final currentCycleCount = _intValue(
      hasCycle
          ? (progress['cycle_progress_count'] ?? progress['progress_count'])
          : progress['progress_count'],
    );

    final cycleStatus =
        progress['cycle_status']?.toString().toLowerCase() ?? '';

    final nextAvailableAt = _parseApiDate(
      progress['next_available_at'],
    );

    final waitingForNextTask =
        nextAvailableAt != null &&
            nextAvailableAt.isAfter(_currentTime);

    final completedCurrentCycle = hasCycle
        ? cycleStatus == 'completed' ||
        (cycleStatus.isEmpty &&
            target > 0 &&
            currentCycleCount >= target)
        : progress['completed_at'] != null ||
        (target > 0 && currentCycleCount >= target);

    // Preserve the previous completed progress during cooldown.
    // This affects presentation only, not backend accounting.
    final showPreviousCompletion =
        hasCycle &&
            waitingForNextTask &&
            cycleStatus == 'cooldown' &&
            progress['completed_at'] != null;

    final displayCompleted =
        completedCurrentCycle || showPreviousCompletion;

    final displayCount = displayCompleted && target > 0
        ? target
        : currentCycleCount;

    final rewards = _asMapList(progress['rewards']);

    final earnedRewards = rewards.where((reward) {
      return reward['status']?.toString().toLowerCase() == 'earned';
    }).toList();

    final bundles = _asMapList(progress['bundles']);

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                const SizedBox(width: 8),
                Icon(
                  displayCompleted
                      ? Icons.check_circle_rounded
                      : isReferralTask
                      ? Icons.people_alt_rounded
                      : Icons.track_changes_rounded,
                  color: displayCompleted
                      ? const Color(0xFF25D366)
                      : const Color(0xFF128C7E),
                ),
              ],
            ),

            if (taskType == 'save_media' || description.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                taskType == 'save_media'
                    ? target > 0
                    ? 'Just Save $target unique '
                    '${target == 1 ? 'status' : 'statuses'} '
                    'to earn mobile data.'
                    : 'Save qualifying statuses to earn mobile data.'
                    : description,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  height: 1.4,
                ),
              ),
            ],

            if (isReferralTask) ...[
              const SizedBox(height: 14),
              _buildReferralActions(
                requiredUniqueSaves: requiredUniqueSaves,
              ),
            ],

            const SizedBox(height: 18),

            Text(
              target > 0
                  ? '$displayCount of $target completed'
                  : '$displayCount completed',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 12),

            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: target > 0
                    ? _progress(displayCount, target)
                    : null,
                minHeight: 9,
                backgroundColor: Colors.grey.shade200,
                valueColor: AlwaysStoppedAnimation<Color>(
                  displayCompleted
                      ? const Color(0xFF25D366)
                      : const Color(0xFF128C7E),
                ),
              ),
            ),

            // Claiming remains available on this screen.
            if (earnedRewards.isNotEmpty) ...[
              const SizedBox(height: 16),
              ...earnedRewards.map(
                    (reward) => _buildEarnedReward(
                  reward: reward,
                  bundles: bundles,
                ),
              ),
            ],

            if (waitingForNextTask) ...[
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.schedule_rounded,
                    size: 19,
                    color: AppColors.textSecondary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Next task available: '
                          '${_remainingText(nextAvailableAt)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ],

            if (nextAvailableAt != null &&
                !waitingForNextTask &&
                cycleStatus == 'cooldown') ...[
              const SizedBox(height: 16),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check_circle_outline_rounded,
                    size: 19,
                    color: Color(0xFF128C7E),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'You can qualify again. '
                          'Refresh to update your progress.',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF128C7E),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildReferralActions({
    required int requiredUniqueSaves,
  }) {
    const accent = Color(0xFF128C7E);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F8F6),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFD7EAE4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: const Color(0xFFDFF1EA),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.people_alt_rounded,
                  size: 23,
                  color: accent,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Invite friends. Earn data.',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _referralExplanation(requiredUniqueSaves),
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          if (!_hasReferralCode)
            const Text(
              'Your referral code is not available yet.',
              style: TextStyle(
                color: AppColors.textSecondary,
              ),
            )
          else ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFE0ECE7),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'YOUR REFERRAL CODE',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SelectableText(
                    widget.referralCode!.trim(),
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 23,
                      letterSpacing: 2,
                      color: accent,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // Keep Copy link and Share link on one row.
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _copyReferralLink,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: accent,
                      side: const BorderSide(
                        color: Color(0xFFB8D8CB),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 13,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(
                      Icons.copy_rounded,
                      size: 18,
                    ),
                    label: const Text('Copy link'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _shareReferralLink,
                    style: FilledButton.styleFrom(
                      backgroundColor: accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 13,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    icon: const Icon(
                      Icons.share_rounded,
                      size: 18,
                    ),
                    label: const Text('Share link'),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEarnedReward({
    required Map<String, dynamic> reward,
    required List<Map<String, dynamic>> bundles,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE1F5EF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.card_giftcard_rounded,
                color: Color(0xFF128C7E),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Data reward earned',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: bundles.isEmpty
                  ? null
                  : () => _openRedemption(
                reward: reward,
                bundles: bundles,
              ),
              child: const Text('Claim data'),
            ),
          ),
        ],
      ),
    );
  }
}