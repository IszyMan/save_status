import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../services/rewards_api_service.dart';
import 'reward_redemption_screen.dart';

class CampaignProgressScreen extends StatefulWidget {
  const CampaignProgressScreen({
    super.key,
    required this.enrolment,
    this.referralCode,
  });

  final Map<String, dynamic> enrolment;
  final String? referralCode;

  @override
  State<CampaignProgressScreen> createState() => _CampaignProgressScreenState();
}

class _CampaignProgressScreenState extends State<CampaignProgressScreen>
    with WidgetsBindingObserver {
  static const _background = Color(0xFFF8FCF9);
  static const _ink = Color(0xFF192F28);
  static const _muted = Color(0xFF465E56);
  static const _green = Color(0xFF0B5945);
  static const _olive = Color(0xFF39532B);
  static const _lemon = Color(0xFFD4F58F);
  static const _lemonSurface = Color(0xFFF0FAD8);
  static const _lemonBorder = Color(0xFFE1EDC2);
  static const _border = Color(0xFFE2EAE4);

  final _api = RewardsApiService();
  late Map<String, dynamic> _enrolment;
  Timer? _cooldownTimer;
  DateTime _now = DateTime.now();
  bool _refreshing = false;
  bool _referralLinkShared = false;

  @override
  void initState() {
    super.initState();
    _enrolment = Map<String, dynamic>.from(widget.enrolment);
    WidgetsBinding.instance.addObserver(this);
    _cooldownTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _cooldownTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshEnrolment();
    }
  }

  List<Map<String, dynamic>> _maps(dynamic value) {
    if (value is! List) return [];
    return value.whereType<Map>().map(Map<String, dynamic>.from).toList();
  }

  Map<String, dynamic> _map(dynamic value) {
    return value is Map ? Map<String, dynamic>.from(value) : {};
  }

  String _text(dynamic value) => value?.toString().trim() ?? '';

  int _int(dynamic value) {
    return value is num ? value.toInt() : int.tryParse(_text(value)) ?? 0;
  }

  DateTime? _parseApiDate(dynamic value) {
    final date = _text(value).replaceFirst(' ', 'T');
    if (date.isEmpty) return null;

    // Timezone-less API timestamps use Africa/Lagos.
    final hasZone = RegExp(
      r'(Z|[+-]\d{2}:?\d{2})$',
      caseSensitive: false,
    ).hasMatch(date);

    return DateTime.tryParse(hasZone ? date : '$date+01:00')?.toLocal();
  }

  String _remainingText(DateTime availableAt) {
    final remaining = availableAt.difference(_now);
    if (remaining <= Duration.zero) return 'Available now';
    if (remaining < const Duration(hours: 1)) return 'Less than 1 hour left';

    final hours = (remaining.inMicroseconds /
        const Duration(hours: 1).inMicroseconds)
        .ceil();

    return '$hours ${hours == 1 ? 'hour' : 'hours'} left';
  }

  String get _referralLink {
    final code = Uri.encodeComponent(_text(widget.referralCode));

    return 'https://play.google.com/store/apps/details'
        '?id=com.iszyman.statusly&referrer=referral_code%3D$code';
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _copyReferralLink() async {
    if (_text(widget.referralCode).isEmpty) return;

    await Clipboard.setData(ClipboardData(text: _referralLink));

    if (mounted) _showMessage('Referral link copied.');
  }

  Future<void> _shareReferralLink(int requiredSaves) async {
    if (_text(widget.referralCode).isEmpty) return;

    final saveRequirement = switch (requiredSaves) {
      1 => 'save 1 WhatsApp status',
      > 1 => 'save $requiredSaves different WhatsApp statuses',
      _ => 'complete the required status saves',
    };

    final result = await SharePlus.instance.share(
      ShareParams(
        title: 'Join me on Statusly',
        text: 'Save WhatsApp statuses with Statusly!\n\n'
            'Download the app using my referral link:\n'
            '$_referralLink\n\n'
            'Note: After installing, please $saveRequirement '
            'in Statusly before your referral counts.',
      ),
    );

    if (mounted && result.status == ShareResultStatus.success) {
      setState(() => _referralLinkShared = true);
    }
  }

  Future<void> _openRedemption(
      Map<String, dynamic> reward,
      List<Map<String, dynamic>> bundles,
      ) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RewardRedemptionScreen(
          reward: reward,
          bundles: bundles,
        ),
      ),
    );

    if (mounted) await _refreshEnrolment();
  }

  Future<void> _refreshEnrolment() async {
    if (!mounted || _refreshing) return;

    setState(() {
      _refreshing = true;
      _now = DateTime.now();
    });

    try {
      final response = await _api.getEnrolments();
      if (!mounted) return;

      final campaignCode = _text(_enrolment['campaign_code']);

      for (final enrolment in _maps(response['enrolments'])) {
        if (_text(enrolment['campaign_code']) == campaignCode) {
          setState(() => _enrolment = enrolment);
          return;
        }
      }

      _showMessage(
        'Your reward offer progress was not found in the latest response.',
      );
    } catch (error) {
      if (mounted) {
        _showMessage(
          'Could not refresh your progress: '
              '${error.toString().replaceFirst('Exception: ', '')}',
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _refreshing = false;
          _now = DateTime.now();
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final campaignName = _text(_enrolment['campaign_name']);
    final status = _text(_enrolment['campaign_status']).toLowerCase();
    final campaignStatus = status.isEmpty ? 'active' : status;
    final tasks = _maps(_enrolment['tasks']);

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _ink,
        surfaceTintColor: Colors.transparent,
        leading: BackButton(
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: const Text(
          'Your progress',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh progress',
            onPressed: _refreshing ? null : _refreshEnrolment,
            icon: _refreshing
                ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: _green,
              ),
            )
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
        child: RefreshIndicator(
          color: _green,
          onRefresh: _refreshEnrolment,
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 48),
            children: [
              if (tasks.isEmpty)
                _panel(
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (campaignName.isNotEmpty) ...[
                        _heading(campaignName),
                        const SizedBox(height: 8),
                      ],
                      const Text('No task progress is available yet.'),
                    ],
                  ),
                )
              else
                for (final progress in tasks)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 20),
                    child: _buildTask(progress, campaignName, campaignStatus),
                  ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTask(
      Map<String, dynamic> progress,
      String campaignName,
      String campaignStatus,
      ) {
    final task = _map(progress['task']);
    final frequencyDays = int.tryParse(
      _text(progress['frequency_days'] ?? task['frequency_days']),
    );

    final frequencyLabel = switch (frequencyDays) {
      0 => 'Continuously',
      1 => 'Daily',
      3 => 'Every 3 days',
      7 => 'Weekly',
      _ => null,
    };
    final title = _text(task['title']);
    final type = _text(task['type']).toLowerCase();
    final isReferral = type == 'referrals';
    final isSave = type == 'save_media';
    final target = _int(task['target_count']);
    final requiredSaves = _int(
      _map(task['qualification_rules'])['required_unique_saves'],
    );

    final hasCycle = progress['cycle_number'] != null ||
        progress['cycle_progress_count'] != null;
    final rawCount = _int(
      progress['cycle_progress_count'] ?? progress['progress_count'],
    );
    final cycleStatus = _text(progress['cycle_status']).toLowerCase();
    final nextAvailable = _parseApiDate(progress['next_available_at']);
    final coolingDown = nextAvailable != null && nextAvailable.isAfter(_now);
    final reachedTarget = target > 0 && rawCount >= target;

    final completed = hasCycle
        ? cycleStatus == 'completed' ||
        (cycleStatus.isEmpty && reachedTarget) ||
        (cycleStatus == 'cooldown' &&
            coolingDown &&
            progress['completed_at'] != null)
        : progress['completed_at'] != null || reachedTarget;

    final goalMet = completed || reachedTarget;
    final count = target > 0
        ? (completed ? target : rawCount.clamp(0, target).toInt())
        : (rawCount < 0 ? 0 : rawCount);

    final rewards = _maps(progress['rewards']);
    final earned = rewards.where((reward) {
      return _text(reward['status']).toLowerCase() == 'earned';
    }).toList();
    final bundles = _maps(progress['bundles']);

    final cycleNumber = _text(progress['cycle_number']);
    final currentRewards = rewards.where((reward) {
      final rewardCycle = _text(reward['cycle_number']);
      return cycleNumber.isEmpty ||
          rewardCycle.isEmpty ||
          rewardCycle == cycleNumber;
    }).toList();

    final claimReady = goalMet &&
        currentRewards.any(
              (reward) => _text(reward['status']).toLowerCase() == 'earned',
        );
    final delivered = goalMet &&
        !claimReady &&
        currentRewards.any(
              (reward) => _text(reward['status']).toLowerCase() == 'delivered',
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _progressCard(
          campaignName: campaignName,
          taskTitle: title,
          status: campaignStatus,
          frequencyLabel: frequencyLabel,
          count: count,
          target: target,
        ),
        if (isReferral) ...[
          const SizedBox(height: 14),
          _referralCard(requiredSaves),
        ],
        const SizedBox(height: 14),
        _timeline(
          isReferral: isReferral,
          isSave: isSave,
          count: count,
          target: target,
          goalMet: goalMet,
          claimReady: claimReady,
          delivered: delivered,
          description: _text(task['description']),
        ),
        for (final reward in earned) ...[
          const SizedBox(height: 12),
          _panel(
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Data reward earned',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10),
                FilledButton(
                  style: _filledStyle(),
                  onPressed: bundles.isEmpty
                      ? null
                      : () => _openRedemption(reward, bundles),
                  child: const Text('Claim data'),
                ),
              ],
            ),
          ),
        ],
        if (nextAvailable != null && coolingDown) ...[
          const SizedBox(height: 12),
          _notice(
            Icons.schedule_rounded,
            'Next task available: ${_remainingText(nextAvailable)}',
          ),
        ] else if (nextAvailable != null && cycleStatus == 'cooldown') ...[
          const SizedBox(height: 12),
          _notice(
            Icons.check_circle_outline_rounded,
            'You can qualify again. Refresh to update your progress.',
          ),
        ],
      ],
    );
  }

  Widget _progressCard({
    required String campaignName,
    required String taskTitle,
    required String status,
    required String? frequencyLabel,
    required int count,
    required int target,
  }) {
    final heading = campaignName.isNotEmpty
        ? campaignName
        : (taskTitle.isNotEmpty ? taskTitle : 'Task');
    final showTaskTitle =
        taskTitle.isNotEmpty && taskTitle.toLowerCase() != heading.toLowerCase();
    final readableStatus = status.replaceAll('_', ' ');
    final statusLabel = '${readableStatus[0].toUpperCase()}'
        '${readableStatus.substring(1)} campaign';
    final countLabel =
    target > 0 ? '$count of $target completed' : '$count completed';

    return _panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              DecoratedBox(
                decoration: const ShapeDecoration(
                  color: Color(0xFFE1F2B8),
                  shape: StadiumBorder(),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  child: Text(
                    statusLabel,
                    style: const TextStyle(
                      color: _olive,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              if (frequencyLabel != null)
                DecoratedBox(
                  decoration: const ShapeDecoration(
                    color: Color(0xFFF6FBE8),
                    shape: StadiumBorder(
                      side: BorderSide(color: _lemonBorder),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.repeat_rounded,
                          size: 13,
                          color: _olive,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            frequencyLabel,
                            style: const TextStyle(
                              color: _olive,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  heading,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 25,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              _arrow(),
            ],
          ),
          if (showTaskTitle) ...[
            const SizedBox(height: 12),
            Text(
              "Target: $taskTitle",
              style: const TextStyle(
                color: _ink,
                fontSize: 16,
                height: 1.3,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Text(
            countLabel,
            style: const TextStyle(
              color: _olive,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          if (target > 0) ...[
            const SizedBox(height: 16),
            ExcludeSemantics(
              child: Container(
                width: double.infinity,
                height: 10,
                decoration: BoxDecoration(
                  color: const Color(0xFFDAE7CE),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: count / target,
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: _lemon,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
      color: _lemonSurface,
      border: _lemonBorder,
    );
  }

  Widget _arrow() {
    return ExcludeSemantics(
      child: Container(
        width: 68,
        height: 68,
        alignment: Alignment.center,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Color(0xFFEBF7CA),
          boxShadow: [
            BoxShadow(
              color: Color(0x29729040),
              blurRadius: 16,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: const CircleAvatar(
          radius: 27,
          backgroundColor: Color(0xFFE2F2B3),
          child: CircleAvatar(
            radius: 19,
            backgroundColor: _lemon,
            child: Icon(Icons.north_east_rounded, color: _olive, size: 22),
          ),
        ),
      ),
    );
  }

  Widget _referralCard(int requiredSaves) {
    final code = _text(widget.referralCode);
    final saveRequirement = requiredSaves == 1
        ? 'save 1 status'
        : 'save $requiredSaves different statuses';
    final qualification = requiredSaves > 0
        ? 'Each friend must install through your link and $saveRequirement '
        'before their referral counts.'
        : 'Each friend must install through your link and meet the campaign '
        'requirements before their referral counts.';

    return _panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _heading('Invite a friend'),
          const SizedBox(height: 12),
          if (code.isEmpty)
            const Text(
              'Your referral code is not available yet.',
              style: TextStyle(color: _muted),
            )
          else ...[
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFF6FBE8),
                border: Border.all(color: _lemonBorder),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 10,
                runSpacing: 4,
                children: [
                  const Text(
                    'Your referral code',
                    style: TextStyle(
                      color: _olive,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SelectableText(
                    code,
                    style: const TextStyle(
                      color: _olive,
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: _green,
                      side: const BorderSide(color: Color(0xFF92B4A4)),
                      minimumSize: const Size(0, 46),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: _copyReferralLink,
                    child: const Text('Copy link', textAlign: TextAlign.center),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    style: _filledStyle(),
                    onPressed: () => _shareReferralLink(requiredSaves),
                    child: const Text('Share link', textAlign: TextAlign.center),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF6FBE8),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text.rich(
              TextSpan(
                children: [
                  const TextSpan(
                    text: 'Note: ',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  TextSpan(text: qualification),
                ],
              ),
              style: const TextStyle(
                color: _olive,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _timeline({
    required bool isReferral,
    required bool isSave,
    required int count,
    required int target,
    required bool goalMet,
    required bool claimReady,
    required bool delivered,
    required String description,
  }) {
    final firstDone = goalMet || count > 0 || (isReferral && _referralLinkShared);
    final remaining = target - count;

    final referralDetail =
    count == 1 ? '1 friend qualified.' : '$count friends qualified.';

    final secondTitle = isReferral
        ? (goalMet
        ? 'Referral goal reached'
        : remaining == 1
        ? 'One more friend needs to qualify'
        : remaining > 1
        ? '$remaining more friends need to qualify'
        : 'Friends qualify')
        : (goalMet
        ? 'Task goal reached'
        : isSave && remaining == 1
        ? 'Save one more status'
        : isSave && remaining > 1
        ? 'Save $remaining more statuses'
        : 'Finish your task');

    return _panel(
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _heading('Task progress'),
          if (description.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(color: _muted, height: 1.4),
            ),
          ],
          const SizedBox(height: 16),
          _step(
            number: 1,
            title: isReferral
                ? 'Share your link'
                : isSave
                ? (firstDone ? 'First status saved' : 'Save your first status')
                : 'Start the task',
            detail: isReferral
                ? 'Invite friends who are new to Statusly.'
                : isSave
                ? (firstDone
                ? 'Your first unique status counted.'
                : 'Save a WhatsApp status in Statusly.')
                : 'Complete the campaign requirements.',
            done: firstDone,
            current: !firstDone,
          ),
          _step(
            number: 2,
            title: secondTitle,
            detail: isReferral
                ? (count > 0
                ? referralDetail
                : 'A referral counts after your friend qualifies.')
                : isSave
                ? 'Each unique status you save counts once.'
                : 'Reach the target to earn your reward.',
            done: goalMet,
            current: firstDone && !goalMet,
          ),
          _step(
            number: 3,
            title: delivered ? 'Data delivered' : 'Claim data',
            detail: delivered
                ? 'Your data reward has been delivered.'
                : claimReady
                ? 'Your data reward is ready to claim.'
                : goalMet
                ? 'Refresh to check the latest reward status.'
                : 'Your reward appears once you finish the task.',
            done: delivered,
            current: claimReady,
            last: true,
          ),
        ],
      ),
    );
  }

  Widget _step({
    required int number,
    required String title,
    required String detail,
    required bool done,
    required bool current,
    bool last = false,
  }) {
    final markerColor = done
        ? const Color(0xFFDDEFE3)
        : current
        ? _lemon
        : const Color(0xFFF1F4ED);

    return Stack(
      children: [
        if (!last)
          const Positioned(
            left: 11,
            top: 12,
            bottom: 0,
            child: SizedBox(width: 1, child: ColoredBox(color: _border)),
          ),
        Padding(
          padding: EdgeInsets.only(bottom: last ? 0 : 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                label: done
                    ? 'Step $number complete'
                    : current
                    ? 'Current step $number'
                    : 'Step $number',
                excludeSemantics: true,
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: markerColor,
                  foregroundColor: done ? _green : _olive,
                  child: done
                      ? const Icon(Icons.check_rounded, size: 15)
                      : Text(
                    '$number',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: _ink,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      detail,
                      style: const TextStyle(
                        color: _muted,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _notice(IconData icon, String message) {
    return _panel(
      Row(
        children: [
          Icon(icon, size: 20, color: _green),
          const SizedBox(width: 8),
          Expanded(child: Text(message, style: const TextStyle(color: _muted))),
        ],
      ),
    );
  }

  Widget _heading(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: _ink,
        fontSize: 18,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  Widget _panel(
      Widget child, {
        Color color = Colors.white,
        Color border = _border,
      }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border),
      ),
      child: child,
    );
  }

  ButtonStyle _filledStyle() {
    return FilledButton.styleFrom(
      backgroundColor: _lemon,
      foregroundColor: _ink,
      minimumSize: const Size(0, 46),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}