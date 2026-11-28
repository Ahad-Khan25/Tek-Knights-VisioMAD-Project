import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../state/controllers.dart';
import '../theme/campus_theme.dart';

/// Branded intro screen matching `01_intro_splash/code.html` from the Stitch UI kit.
/// Features the Cotton Rose -> Lilac -> Lavender Veil wave gradient, centered
/// graduation-cap map-pin logo, "Skip" button, pulsing loading dots, and fallback timer.
class IntroScreen extends StatefulWidget {
  final VoidCallback onFinished;

  const IntroScreen({
    super.key,
    required this.onFinished,
  });

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with SingleTickerProviderStateMixin {
  Timer? _autoFinishTimer;
  late final AnimationController _animController;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    // 4.2s auto-transition (within the 4-6s spec, with immediate Skip option)
    _autoFinishTimer = Timer(const Duration(milliseconds: 4200), _finish);
  }

  void _finish() {
    if (_completed || !mounted) return;
    _completed = true;
    _autoFinishTimer?.cancel();
    widget.onFinished();
  }

  @override
  void dispose() {
    _autoFinishTimer?.cancel();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reducedMotion =
        MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    if (reducedMotion && !_completed) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _finish());
    }

    String campusSubtitle = 'COMSATS University Islamabad · Wah Campus';
    try {
      final auth = context.watch<AuthController>();
      campusSubtitle = auth.currentUniversity.name;
    } catch (_) {}

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: CampusColors.headerWaveGradientLight,
        ),
        child: CustomPaint(
          painter: const WavePatternPainter(opacity: 0.25),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  // Top-right Skip button
                  Align(
                    alignment: Alignment.topRight,
                    child: TextButton(
                      onPressed: _finish,
                      style: TextButton.styleFrom(
                        minimumSize: const Size(72, 48),
                        foregroundColor: CampusColors.spaceIndigo,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: CampusColors.spaceIndigo,
                        ),
                      ),
                    ),
                  ),

                  // Centered Brand Logo & Title
                  AnimatedBuilder(
                    animation: _animController,
                    builder: (context, child) {
                      final scale = reducedMotion
                          ? 1.0
                          : 0.96 + (_animController.value * 0.06);
                      return Transform.scale(scale: scale, child: child);
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            color: CampusColors.lightSurfaceCard
                                .withValues(alpha: 0.95),
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: const <BoxShadow>[
                              BoxShadow(
                                color: Color(0x2E2E294E),
                                blurRadius: 24,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: 56,
                            height: 56,
                            child: CustomPaint(
                              painter: CampusLogoPainter(),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Campus Navigator',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            height: 36 / 28,
                            letterSpacing: -0.3,
                            color: CampusColors.spaceIndigo,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Find your way around campus',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: CampusColors.spaceIndigo,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          campusSubtitle,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: CampusColors.blueSlate,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Bottom pulsing 3-dot indicator
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: AnimatedBuilder(
                      animation: _animController,
                      builder: (context, _) {
                        final v = _animController.value;
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            _buildDot(0.45 + 0.55 * (1.0 - v)),
                            const SizedBox(width: 8),
                            _buildDot(0.35 + 0.65 * v),
                            const SizedBox(width: 8),
                            _buildDot(0.25 + 0.50 * v),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDot(double alpha) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: alpha.clamp(0.2, 1.0)),
        shape: BoxShape.circle,
      ),
    );
  }
}
