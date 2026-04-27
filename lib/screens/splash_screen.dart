import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import '../theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _shieldController;
  late AnimationController _loadingController;
  late AnimationController _particleController;
  late Animation<double> _shieldScale;
  late Animation<double> _shieldGlow;
  late Animation<double> _loadingWidth;

  @override
  void initState() {
    super.initState();

    _shieldController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _shieldScale = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shieldController, curve: Curves.elasticOut),
    );
    _shieldGlow = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _shieldController, curve: Curves.easeInOut),
    );

    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );
    _loadingWidth = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _loadingController, curve: Curves.easeInOut),
    );

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();

    _startSequence();
  }

  void _startSequence() async {
    await Future.delayed(const Duration(milliseconds: 400));
    _shieldController.forward();
    await Future.delayed(const Duration(milliseconds: 1000));
    _loadingController.forward();
    await Future.delayed(const Duration(milliseconds: 3200));
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/menu');
    }
  }

  @override
  void dispose() {
    _shieldController.dispose();
    _loadingController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.bgGradient),
        child: Stack(
          children: [
            // Animated particle field
            AnimatedBuilder(
              animation: _particleController,
              builder: (_, __) => CustomPaint(
                painter: _ParticlePainter(_particleController.value),
                size: MediaQuery.of(context).size,
              ),
            ),

            // Main content
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ── Animated cyber shield ──────────────────────────
                  AnimatedBuilder(
                    animation: _shieldController,
                    builder: (_, __) => Transform.scale(
                      scale: _shieldScale.value,
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.neonCyan.withOpacity(_shieldGlow.value * 0.7),
                              blurRadius: 50,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: const _AnimatedShieldPainterWidget(),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // ── Neon glitch title ─────────────────────────────
                  AnimatedTextKit(
                    animatedTexts: [
                      TypewriterAnimatedText(
                        'CYBERQUIZ',
                        textStyle: AppTheme.displayLarge.copyWith(fontSize: 40),
                        speed: const Duration(milliseconds: 120),
                        cursor: '█',
                      ),
                    ],
                    totalRepeatCount: 1,
                  )
                      .animate(key: const ValueKey('splash_title'))
                      .fadeIn(delay: 1200.ms, duration: 400.ms),

                  const SizedBox(height: 8),

                  Text(
                    'CYBERSECURITY CHALLENGE',
                    style: AppTheme.bodyMedium.copyWith(
                      letterSpacing: 6,
                      color: AppTheme.neonCyan.withOpacity(0.7),
                    ),
                  )
                      .animate(key: const ValueKey('splash_subtitle'))
                      .fadeIn(delay: 2000.ms, duration: 600.ms)
                      .slideY(begin: 0.3),

                  const SizedBox(height: 60),

                  // ── Loading bar ────────────────────────────────────
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 60),
                    child: Column(
                      children: [
                        AnimatedBuilder(
                          animation: _loadingWidth,
                          builder: (_, __) => Column(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: AppTheme.surface,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: FractionallySizedBox(
                                    widthFactor: _loadingWidth.value,
                                    alignment: Alignment.centerLeft,
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: AppTheme.cyanGradient,
                                        borderRadius: BorderRadius.circular(8),
                                        boxShadow: AppTheme.cyanGlow(blur: 8),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'INITIALIZING SECURITY PROTOCOLS...',
                                style: AppTheme.bodyMedium.copyWith(
                                  fontSize: 11,
                                  letterSpacing: 2,
                                  color: AppTheme.neonCyan.withOpacity(0.6),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ).animate(key: const ValueKey('splash_loading')).fadeIn(delay: 1800.ms, duration: 500.ms),
                ],
              ),
            ),

            // Version tag
            Positioned(
              bottom: 32,
              left: 0,
              right: 0,
              child: Text(
                'v1.0  |  SECURE LEARNING PLATFORM',
                textAlign: TextAlign.center,
                style: AppTheme.bodyMedium.copyWith(
                  fontSize: 11,
                  letterSpacing: 3,
                  color: AppTheme.textSec.withOpacity(0.4),
                ),
              ).animate(key: const ValueKey('splash_version')).fadeIn(delay: 2500.ms),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shield Painter Widget ───────────────────────────────────────────────────
class _AnimatedShieldPainterWidget extends StatefulWidget {
  const _AnimatedShieldPainterWidget();
  @override
  State<_AnimatedShieldPainterWidget> createState() =>
      _AnimatedShieldPainterWidgetState();
}

class _AnimatedShieldPainterWidgetState
    extends State<_AnimatedShieldPainterWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: 2.seconds)..repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => CustomPaint(
        painter: _ShieldPainter(_ctrl.value),
        size: const Size(160, 160),
      ),
    );
  }
}

class _ShieldPainter extends CustomPainter {
  final double t;
  _ShieldPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    // Outer glow rings
    for (int i = 3; i >= 1; i--) {
      final gPaint = Paint()
        ..color = AppTheme.neonCyan.withOpacity(0.08 * i * (0.5 + 0.5 * t))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2;
      canvas.drawCircle(Offset(cx, cy), 65.0 + i * 8 + t * 4, gPaint);
    }

    // Shield shape
    final path = Path();
    path.moveTo(cx, cy - 58);
    path.cubicTo(cx + 42, cy - 58, cx + 58, cy - 20, cx + 58, cy);
    path.cubicTo(cx + 58, cy + 36, cx + 28, cy + 50, cx, cy + 62);
    path.cubicTo(cx - 28, cy + 50, cx - 58, cy + 36, cx - 58, cy);
    path.cubicTo(cx - 58, cy - 20, cx - 42, cy - 58, cx, cy - 58);
    path.close();

    // Gradient fill
    final gradient = RadialGradient(
      center: Alignment(0, -0.3),
      radius: 0.8,
      colors: [
        AppTheme.neonCyan.withOpacity(0.25 + 0.1 * t),
        AppTheme.bgMid.withOpacity(0.9),
      ],
    ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: 60));

    canvas.drawPath(path, Paint()..shader = gradient);

    // Shield border
    canvas.drawPath(
      path,
      Paint()
        ..color = AppTheme.neonCyan.withOpacity(0.7 + 0.3 * t)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );

    // Lock icon inside shield
    _drawLock(canvas, cx, cy, t);
  }

  void _drawLock(Canvas canvas, double cx, double cy, double t) {
    final paint = Paint()
      ..color = AppTheme.neonCyan.withOpacity(0.9 + 0.1 * t)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    // Lock body
    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx, cy + 6), width: 30, height: 22),
      const Radius.circular(5),
    );
    canvas.drawRRect(
        bodyRect,
        Paint()
          ..color = AppTheme.neonCyan.withOpacity(0.3)
          ..style = PaintingStyle.fill);
    canvas.drawRRect(bodyRect, paint);

    // Lock shackle
    final shacklePath = Path();
    shacklePath.moveTo(cx - 10, cy - 2);
    shacklePath.lineTo(cx - 10, cy - 14);
    shacklePath.arcToPoint(
      Offset(cx + 10, cy - 14),
      radius: const Radius.circular(10),
      clockwise: false,
    );
    shacklePath.lineTo(cx + 10, cy - 2);
    canvas.drawPath(shacklePath, paint);

    // Keyhole
    canvas.drawCircle(Offset(cx, cy + 6), 5, paint);
    canvas.drawLine(
        Offset(cx, cy + 11), Offset(cx, cy + 15),
        paint..strokeWidth = 2.5);
  }

  @override
  bool shouldRepaint(_ShieldPainter old) => old.t != t;
}

// ── Particle Painter ────────────────────────────────────────────────────────
class _ParticlePainter extends CustomPainter {
  final double t;
  static final _rng = Random(42);
  static final _particles = List.generate(40, (i) => [
    _rng.nextDouble(), _rng.nextDouble(), _rng.nextDouble(), _rng.nextDouble(),
  ]);

  _ParticlePainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    for (final p in _particles) {
      final x = p[0] * size.width;
      final y = (p[1] + t * p[2] * 0.3) % 1.0 * size.height;
      final opacity = (0.1 + p[3] * 0.3) * (0.5 + 0.5 * sin(t * pi * 2 + p[2] * pi));
      paint.color = AppTheme.neonCyan.withOpacity(opacity);
      canvas.drawCircle(Offset(x, y), 1.5 + p[3] * 2, paint);
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) => old.t != t;
}
