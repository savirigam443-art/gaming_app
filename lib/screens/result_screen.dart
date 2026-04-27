import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import '../models/category.dart';
import '../theme/app_theme.dart';
import 'certificate_screen.dart';

class ResultScreen extends StatefulWidget {
  final int score;
  final int total;
  final QuizCategory category;

  const ResultScreen({
    super.key,
    required this.score,
    required this.total,
    required this.category,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with TickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _trophyController;
  late AnimationController _countController;
  late Animation<int> _countAnim;

  @override
  void initState() {
    super.initState();

    _confettiController = ConfettiController(duration: const Duration(seconds: 4));

    _trophyController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _countController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _countAnim = IntTween(begin: 0, end: widget.score).animate(
      CurvedAnimation(parent: _countController, curve: Curves.easeOutCubic),
    );

    _startAnimations();
  }

  void _startAnimations() async {
    await Future.delayed(500.ms);
    _countController.forward();
    if (widget.score / widget.total >= 0.7) {
      await Future.delayed(200.ms);
      _confettiController.play();
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _trophyController.dispose();
    _countController.dispose();
    super.dispose();
  }

  double get _percentage => widget.score / widget.total;

  int get _stars {
    if (_percentage >= 0.8) return 3;
    if (_percentage >= 0.6) return 2;
    if (_percentage >= 0.4) return 1;
    return 0;
  }

  String get _message {
    if (_percentage >= 0.9) return 'CYBER EXPERT! 🏆';
    if (_percentage >= 0.7) return 'GREAT DEFENDER! 🛡️';
    if (_percentage >= 0.5) return 'GOOD PROGRESS! 📈';
    return 'KEEP LEARNING! 💪';
  }

  Color get _accentColor {
    if (_percentage >= 0.7) return AppTheme.neonGreen;
    if (_percentage >= 0.5) return AppTheme.warning;
    return AppTheme.danger;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(decoration: const BoxDecoration(gradient: AppTheme.bgGradient)),

          // Confetti
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              numberOfParticles: 30,
              colors: const [
                AppTheme.neonCyan,
                AppTheme.neonGreen,
                Colors.yellow,
                Colors.orange,
                Colors.purple,
              ],
              gravity: 0.3,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                children: [
                  // Header
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () =>
                            Navigator.pushNamedAndRemoveUntil(context, '/menu', (_) => false),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: AppTheme.glassCard(),
                          child: const Icon(Icons.home_rounded,
                              color: AppTheme.neonCyan, size: 20),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Text('QUIZ COMPLETE', style: AppTheme.displayMedium),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Trophy
                  AnimatedBuilder(
                    animation: _trophyController,
                    builder: (_, __) => Transform.translate(
                      offset: Offset(0, -10 * _trophyController.value),
                      child: Container(
                        width: 160,
                        height: 160,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _accentColor.withOpacity(0.1),
                          boxShadow: [
                            BoxShadow(
                              color: _accentColor.withOpacity(0.4),
                              blurRadius: 50,
                              spreadRadius: 10,
                            ),
                          ],
                        ),
                        child: CustomPaint(
                          painter: _TrophyPainter(_trophyController.value, _accentColor),
                        ),
                      ),
                    ),
                  )
                      .animate(key: const ValueKey('result_trophy'))
                      .scale(
                        begin: const Offset(0, 0),
                        duration: 600.ms,
                        curve: Curves.elasticOut,
                      )
                      .fadeIn(duration: 300.ms),

                  const SizedBox(height: 24),

                  // Score counter
                  AnimatedBuilder(
                    animation: _countAnim,
                    builder: (_, __) => RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(children: [
                        TextSpan(
                          text: '${_countAnim.value}',
                          style: AppTheme.displayLarge.copyWith(
                            fontSize: 72,
                            color: _accentColor,
                          ),
                        ),
                        TextSpan(
                          text: '/${widget.total}',
                          style: AppTheme.displayMedium.copyWith(
                            color: AppTheme.textSec,
                          ),
                        ),
                      ]),
                    ),
                  ).animate(key: const ValueKey('result_score')).fadeIn(delay: 400.ms),

                  Text(_message,
                      style: AppTheme.titleLarge.copyWith(color: _accentColor))
                      .animate(key: const ValueKey('result_msg'))
                      .fadeIn(delay: 600.ms)
                      .slideY(begin: 0.2),

                  const SizedBox(height: 24),

                  // Stars
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(3, (i) {
                      final earned = i < _stars;
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Icon(
                          earned ? Icons.star_rounded : Icons.star_outline_rounded,
                          color: earned ? Colors.amber : AppTheme.surface,
                          size: 50,
                        )
                            .animate(key: ValueKey('star_$i'))
                            .scale(
                              delay: Duration(milliseconds: 800 + i * 200),
                              duration: 400.ms,
                              curve: Curves.elasticOut,
                              begin: const Offset(0, 0),
                            )
                            .fadeIn(delay: Duration(milliseconds: 700 + i * 200)),
                      );
                    }),
                  ),

                  const SizedBox(height: 32),

                  // Stats grid
                  _buildStatsGrid().animate(key: const ValueKey('result_stats')).fadeIn(delay: 1200.ms).slideY(begin: 0.3),

                  const SizedBox(height: 32),

                  // Buttons
                  _buildButtons(context),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsGrid() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: AppTheme.glassCard(borderColor: _accentColor),
      child: Column(
        children: [
          Text('PERFORMANCE REPORT',
              style: AppTheme.bodyMedium.copyWith(letterSpacing: 3)),
          const SizedBox(height: 16),
          Row(
            children: [
              _StatCell(
                  label: 'CORRECT',
                  value: '${widget.score}',
                  color: AppTheme.neonGreen),
              _vDivider(),
              _StatCell(
                  label: 'WRONG',
                  value: '${widget.total - widget.score}',
                  color: AppTheme.danger),
              _vDivider(),
              _StatCell(
                  label: 'ACCURACY',
                  value: '${(_percentage * 100).toStringAsFixed(0)}%',
                  color: _accentColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _vDivider() => Container(
        height: 40,
        width: 1,
        color: AppTheme.neonCyan.withOpacity(0.2),
        margin: const EdgeInsets.symmetric(horizontal: 12),
      );

  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        // Certificate button (if passed)
        if (_percentage >= 0.6)
          GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CertificateScreen(
                  score: widget.score,
                  total: widget.total,
                  category: widget.category,
                ),
              ),
            ),
            child: Container(
              width: double.infinity,
              height: 58,
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                gradient: AppTheme.greenGradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: AppTheme.greenGlow(),
              ),
              child: Center(
                child: Text('🏅  GET CERTIFICATE',
                    style: AppTheme.labelLarge.copyWith(
                      fontSize: 16,
                      letterSpacing: 2,
                      color: AppTheme.bgDeep,
                    )),
              ),
            ),
          )
              .animate(key: const ValueKey('result_cert'))
              .fadeIn(delay: 1400.ms)
              .shimmer(delay: 1600.ms, duration: 1000.ms, color: AppTheme.neonGreen),

        // Retry
        GestureDetector(
          onTap: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  // ignore: avoid_types_as_parameter_names
                  _QuizRestart(category: widget.category),
            ),
          ),
          child: Container(
            width: double.infinity,
            height: 58,
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              gradient: AppTheme.cyanGradient,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppTheme.cyanGlow(),
            ),
            child: Center(
              child: Text('🔄  TRY AGAIN',
                  style: AppTheme.labelLarge.copyWith(
                    fontSize: 16,
                    letterSpacing: 2,
                  )),
            ),
          ),
        ).animate(key: const ValueKey('result_retry')).fadeIn(delay: 1600.ms),

        // Home
        GestureDetector(
          onTap: () =>
              Navigator.pushNamedAndRemoveUntil(context, '/menu', (_) => false),
          child: Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.neonCyan.withOpacity(0.3)),
            ),
            child: Center(
              child: Text('🏠  HOME',
                  style: AppTheme.labelLarge.copyWith(
                    fontSize: 16,
                    letterSpacing: 2,
                    color: AppTheme.neonCyan,
                  )),
            ),
          ),
        ).animate(key: const ValueKey('result_home')).fadeIn(delay: 1800.ms),
      ],
    );
  }
}

class _StatCell extends StatelessWidget {
  final String label, value;
  final Color color;
  const _StatCell({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(value,
              style: AppTheme.displayMedium.copyWith(color: color, fontSize: 32)),
          const SizedBox(height: 4),
          Text(label,
              style: AppTheme.bodyMedium.copyWith(fontSize: 11, letterSpacing: 2)),
        ],
      ),
    );
  }
}

// ── Trophy Painter ───────────────────────────────────────────────────────────
class _TrophyPainter extends CustomPainter {
  final double t;
  final Color color;
  _TrophyPainter(this.t, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final paint = Paint()
      ..color = color.withOpacity(0.9)
      ..style = PaintingStyle.fill;

    // Cup
    final cupPath = Path();
    cupPath.moveTo(cx - 32, cy - 30);
    cupPath.lineTo(cx - 26, cy + 10);
    cupPath.quadraticBezierTo(cx, cy + 30, cx + 26, cy + 10);
    cupPath.lineTo(cx + 32, cy - 30);
    cupPath.close();
    canvas.drawPath(cupPath, paint);

    // Handles
    canvas.drawArc(
      Rect.fromCenter(center: Offset(cx - 32, cy - 10), width: 22, height: 30),
      -3.14 / 2, 3.14, false,
      Paint()
        ..color = color.withOpacity(0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5,
    );
    canvas.drawArc(
      Rect.fromCenter(center: Offset(cx + 32, cy - 10), width: 22, height: 30),
      3.14 / 2, 3.14, false,
      Paint()
        ..color = color.withOpacity(0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5,
    );

    // Base
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, cy + 38), width: 44, height: 10),
        const Radius.circular(5),
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, cy + 28), width: 14, height: 20),
        const Radius.circular(4),
      ),
      paint,
    );

    // Star on cup
    _drawStar(canvas, Offset(cx, cy - 10), 14, color: Colors.white.withOpacity(0.9));
  }

  void _drawStar(Canvas canvas, Offset center, double r, {required Color color}) {
    final path = Path();
    for (int i = 0; i < 5; i++) {
      final outer = Offset(
        center.dx + r * cos((-pi / 2) + i * 2 * pi / 5),
        center.dy + r * sin((-pi / 2) + i * 2 * pi / 5),
      );
      final inner = Offset(
        center.dx + (r / 2.4) * cos((-pi / 2) + (i + 0.5) * 2 * pi / 5),
        center.dy + (r / 2.4) * sin((-pi / 2) + (i + 0.5) * 2 * pi / 5),
      );
      if (i == 0) path.moveTo(outer.dx, outer.dy);
      else path.lineTo(outer.dx, outer.dy);
      path.lineTo(inner.dx, inner.dy);
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_TrophyPainter old) => old.t != t;
}

// Shim class for retry navigation
class _QuizRestart extends StatelessWidget {
  final QuizCategory category;
  const _QuizRestart({required this.category});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Navigator.pushReplacementNamed(context, '/quiz', arguments: category);
    });
    return const SizedBox.shrink();
  }
}
