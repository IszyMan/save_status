import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import '../services/ads_service.dart';

class StatuslyBanner extends StatelessWidget {
  const StatuslyBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final ads = AdsService.instance;

    return AnimatedBuilder(
      animation: ads,
      builder: (context, child) {
        if (!ads.canShowAds || ads.busy) {
          return const SizedBox.shrink();
        }

        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth.floor();

            if (width <= 0) {
              return const SizedBox.shrink();
            }

            return _LoadedBanner(
              key: ValueKey(width),
              width: width,
            );
          },
        );
      },
    );
  }
}

class _LoadedBanner extends StatefulWidget {
  final int width;

  const _LoadedBanner({
    super.key,
    required this.width,
  });

  @override
  State<_LoadedBanner> createState() => _LoadedBannerState();
}

class _LoadedBannerState extends State<_LoadedBanner> {
  BannerAd? _banner;
  AdSize? _size;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadBanner();
  }

  Future<void> _loadBanner() async {
    try {
      final size = await AdSize.getLargeAnchoredAdaptiveBannerAdSize(
        widget.width,
      );

      if (!mounted || size == null) return;
      if (!AdsService.instance.canShowAds) return;

      setState(() {
        _size = size;
      });

      final banner = BannerAd(
        adUnitId: AdsService.bannerAdUnitId,
        size: size,
        request: const AdRequest(),
        listener: BannerAdListener(
          onAdLoaded: (ad) {
            if (!mounted) return;

            setState(() {
              _loaded = true;
            });
          },
          onAdFailedToLoad: (ad, error) {
            ad.dispose();

            debugPrint(
              'Banner failed to load: '
                  '${error.code}: ${error.message}',
            );

            if (!mounted) return;

            setState(() {
              _banner = null;
              _size = null;
              _loaded = false;
            });
          },
        ),
      );

      _banner = banner;
      await banner.load();
    } catch (error) {
      debugPrint('Unable to load banner: $error');

      if (!mounted) return;

      _banner?.dispose();

      setState(() {
        _banner = null;
        _size = null;
        _loaded = false;
      });
    }
  }

  @override
  void dispose() {
    _banner?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = _size;
    final banner = _banner;

    if (size == null) {
      return const SizedBox.shrink();
    }

    // Reserve the banner area while loading.
    return ColoredBox(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: SizedBox(
            width: size.width.toDouble(),
            height: size.height.toDouble(),
            child: _loaded && banner != null
                ? AdWidget(ad: banner)
                : null,
          ),
        ),
      ),
    );
  }
}