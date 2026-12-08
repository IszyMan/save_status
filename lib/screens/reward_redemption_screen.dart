import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/rewards_api_service.dart';

class RewardRedemptionScreen extends StatefulWidget {
  const RewardRedemptionScreen({
    super.key,
    required this.reward,
    required this.bundles,
  });

  final Map<String, dynamic> reward;
  final List<Map<String, dynamic>> bundles;

  @override
  State<RewardRedemptionScreen> createState() =>
      _RewardRedemptionScreenState();
}

class _RewardRedemptionScreenState extends State<RewardRedemptionScreen> {
  static const _background = Color(0xFFF8FCF9);
  static const _ink = Color(0xFF192F28);
  static const _muted = Color(0xFF465E56);
  static const _green = Color(0xFF0B5945);
  static const _olive = Color(0xFF39532B);
  static const _lemon = Color(0xFFD4F58F);
  static const _lemonSurface = Color(0xFFF0FAD8);
  static const _lemonBorder = Color(0xFFE1EDC2);
  static const _border = Color(0xFFE2EAE4);

  static const _supportedNetworks = ['mtn', 'airtel', 'glo'];

  final _api = RewardsApiService();
  final _phoneController = TextEditingController();

  String? _selectedNetwork;
  bool _submitting = false;
  String? _redemptionStatus;
  String? _message;

  bool get _formLocked => _submitting || _redemptionStatus != null;

  String _text(Object? value) => value?.toString().trim() ?? '';

  Map<String, dynamic>? get _selectedBundle {
    if (_selectedNetwork == null) return null;

    for (final bundle in widget.bundles) {
      if (_text(bundle['network']).toLowerCase() == _selectedNetwork) {
        return bundle;
      }
    }

    return null;
  }

  List<String> get _availableNetworks {
    return widget.bundles
        .map((bundle) => _text(bundle['network']).toLowerCase())
        .where(_supportedNetworks.contains)
        .toSet()
        .toList();
  }

  String _networkName(String network) => switch (network) {
    'mtn' => 'MTN',
    'airtel' => 'Airtel',
    'glo' => 'Glo',
    _ => network.toUpperCase(),
  };

  String _dataAmount(Object? value, Object? bundleName) {
    final amount = double.tryParse(_text(value));

    if (amount == null || !amount.isFinite || amount <= 0) {
      final name = _text(bundleName);
      return name.isEmpty ? 'Data bundle' : name;
    }

    if (amount >= 1000) {
      final gb = (amount / 1000)
          .toStringAsFixed(2)
          .replaceAll(RegExp(r'\.?0+$'), '');

      return '$gb GB';
    }

    return '${amount.toStringAsFixed(0)} MB';
  }

  Future<void> _redeem() async {
    if (_formLocked) return;

    final rewardId = _text(widget.reward['reward_id']);
    final network = _selectedNetwork;
    final phone = _phoneController.text.trim();

    if (rewardId.isEmpty) {
      setState(() => _message = 'Reward information is unavailable.');
      return;
    }

    if (network == null || _selectedBundle == null) {
      setState(() => _message = 'Please select a network.');
      return;
    }

    if (!RegExp(r'^(?:0[789]\d{9}|\+?234[789]\d{9})$').hasMatch(phone)) {
      setState(() => _message = 'Enter a valid Nigerian phone number.');
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _submitting = true;
      _message = null;
    });

    try {
      final response = await _api.redeemReward(
        rewardId: rewardId,
        network: network,
        phone: phone,
      );

      if (!mounted) return;

      final rawRedemption = response['redemption'];
      final redemption = rawRedemption is Map
          ? Map<String, dynamic>.from(rawRedemption)
          : response;

      final status = _text(redemption['status']).toLowerCase();
      final message = _text(redemption['message'] ?? response['message']);

      setState(() {
        _redemptionStatus = status.isEmpty ? 'processing' : status;
        _message = message.isEmpty ? null : message;
      });

      if (_redemptionStatus == 'delivered') {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Your reward has been delivered.'),
          ),
        );
      }
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _message = error.toString().replaceFirst('Exception: ', '');
      });
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final networks = _availableNetworks;
    final status = _redemptionStatus;
    final message = _message;

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: _ink,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Redeem reward',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: _border),
        ),
      ),
      body: SafeArea(
        top: false,
        child: networks.isEmpty
            ? const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'No data bundles are available for this reward.',
              textAlign: TextAlign.center,
              style: TextStyle(color: _muted),
            ),
          ),
        )
            : ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 48),
          children: [
            _label('Choose your network'),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              initialValue: _selectedNetwork,
              decoration: _fieldDecoration('Select network'),
              isExpanded: true,
              dropdownColor: Colors.white,
              style: const TextStyle(
                color: _ink,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
              items: [
                for (final network in networks)
                  DropdownMenuItem(
                    value: network,
                    child: Text(_networkName(network)),
                  ),
              ],
              onChanged: _formLocked
                  ? null
                  : (value) {
                setState(() {
                  _selectedNetwork = value;
                  _message = null;
                });
              },
            ),
            const SizedBox(height: 16),
            _buildBundleCard(),
            const SizedBox(height: 18),
            _label('Phone number'),
            const SizedBox(height: 8),
            TextField(
              controller: _phoneController,
              enabled: !_formLocked,
              keyboardType: TextInputType.phone,
              autofillHints: const [AutofillHints.telephoneNumber],
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
              ],
              decoration: _fieldDecoration(
                'Enter recipient phone number',
              ),
            ),
            if (status != null) ...[
              const SizedBox(height: 14),
              _buildStatus(status, message),
            ] else if (message != null) ...[
              const SizedBox(height: 14),
              Semantics(
                liveRegion: true,
                child: Text(
                  message,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            FilledButton(
              onPressed: _formLocked ? null : _redeem,
              // Inherit the original button colors from the app theme.
              style: FilledButton.styleFrom(
                backgroundColor: _lemon,
                foregroundColor: _ink,
                minimumSize: const Size(0, 48),
                shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(fontWeight: FontWeight.w800),
              ),
              child: _submitting
                  ? SizedBox.square(
                dimension: 20,
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.primary,
                  strokeWidth: 2,
                  semanticsLabel: 'Submitting redemption',
                ),
              )
                  : const Text('Confirm redemption'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String value) {
    return Text(
      value,
      style: const TextStyle(
        color: _ink,
        fontSize: 15,
        fontWeight: FontWeight.w800,
      ),
    );
  }

  InputDecoration _fieldDecoration(String hint) {
    const radius = BorderRadius.all(Radius.circular(11));
    const outline = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: _border),
    );

    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: _muted),
      filled: true,
      fillColor: _formLocked ? const Color(0xFFEEF3EF) : Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      border: outline,
      enabledBorder: outline,
      disabledBorder: outline,
      focusedBorder: const OutlineInputBorder(
        borderRadius: radius,
        borderSide: BorderSide(color: _green, width: 1.5),
      ),
    );
  }

  Widget _buildBundleCard() {
    final bundle = _selectedBundle;
    final validity = _text(bundle?['validity_label']);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _lemonSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _lemonBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Data bundle',
                  style: TextStyle(
                    color: _olive,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                if (bundle == null)
                  const Text(
                    'Select a network to view its bundle.',
                    style: TextStyle(color: _muted, height: 1.4),
                  )
                else ...[
                  Text(
                    _dataAmount(
                      bundle['data_amount_mb'],
                      bundle['bundle_name'],
                    ),
                    style: const TextStyle(
                      color: _ink,
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (validity.isNotEmpty) ...[
                    const SizedBox(height: 5),
                    Text(validity, style: const TextStyle(color: _olive)),
                  ],
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          const CircleAvatar(
            radius: 29,
            backgroundColor: Color(0xFFE1F2B8),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: _lemon,
              child: Icon(Icons.signal_cellular_alt_rounded, color: _olive),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatus(String status, String? message) {
    final (title, fallback, icon, surface, accent) = switch (status) {
      'delivered' => (
      'Delivered',
      'Your reward has been delivered.',
      Icons.check_circle_outline_rounded,
      const Color(0xFFDEF1E6),
      _green,
      ),
      'already_claimed' => (
      'Already claimed',
      'You have already claimed this reward.',
      Icons.check_circle_outline_rounded,
      const Color(0xFFDEF1E6),
      _green,
      ),
      'review' || 'under_review' => (
      'Under review',
      'This redemption is being reviewed.',
      Icons.info_outline,
      const Color(0xFFFFF1D9),
      const Color(0xFF704812),
      ),
      'failed' || 'rejected' || 'cancelled' => (
      '${status[0].toUpperCase()}${status.substring(1)}',
      'Check Reward history for the latest details.',
      Icons.error_outline,
      const Color(0xFFFCE9E7),
      const Color(0xFF952820),
      ),
      'processing' || 'pending' || 'submitting' => (
      'Processing',
      'Your redemption has been submitted.',
      Icons.schedule_rounded,
      _lemonSurface,
      _olive,
      ),
      _ => (
      '${status[0].toUpperCase()}'
          '${status.substring(1).replaceAll('_', ' ')}',
      'Check Reward history for the latest details.',
      Icons.info_outline,
      _lemonSurface,
      _olive,
      ),
    };

    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 15,
              backgroundColor: status == 'processing' ||
                  status == 'pending' ||
                  status == 'submitting'
                  ? _lemon
                  : Colors.white,
              child: Icon(icon, size: 17, color: accent),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: accent,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    message ?? fallback,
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
    );
  }
}