
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import '../models/category.dart';
import '../theme/app_theme.dart';

class CertificateScreen extends StatefulWidget {
  final int score;
  final int total;
  final QuizCategory category;

  const CertificateScreen({
    super.key,
    required this.score,
    required this.total,
    required this.category,
  });

  @override
  State<CertificateScreen> createState() => _CertificateScreenState();
}

class _CertificateScreenState extends State<CertificateScreen>
    with SingleTickerProviderStateMixin {
  late ConfettiController _confettiController;
  late AnimationController _glowController;
  bool _stampVisible = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 5));
    _glowController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _startSequence();
  }

  void _startSequence() async {
    await Future.delayed(800.ms);
    _confettiController.play();
    await Future.delayed(1200.ms);
    if (mounted) setState(() => _stampVisible = true);
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _glowController.dispose();
    super.dispose();
  }

  String get _grade {
    final pct = widget.score / widget.total;
    if (pct >= 0.9) return 'A+';
    if (pct >= 0.8) return 'A';
    if (pct >= 0.7) return 'B+';
    return 'B';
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
              numberOfParticles: 25,
              colors: const [
                AppTheme.neonCyan,
                AppTheme.neonGreen,
                Colors.amber,
                Colors.purple,
                Colors.pink,
              ],
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Back button
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: AppTheme.glassCard(),
                          child: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: AppTheme.neonCyan, size: 18),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Text('CERTIFICATE', style: AppTheme.displayMedium),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Certificate card — slides in from bottom
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: _CertificateCard(
                      category: widget.category,
                      score: widget.score,
                      total: widget.total,
                      grade: _grade,
                      stampVisible: _stampVisible,
                    )
                        .animate(key: const ValueKey('cert_card'))
                        .slideY(
                          begin: 1.0,
                          duration: 700.ms,
                          curve: Curves.easeOutCubic,
                        )
                        .fadeIn(duration: 400.ms),
                  ),
                ),

                const SizedBox(height: 24),

                // Download button (glowing)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: AnimatedBuilder(
                    animation: _glowController,
                    builder: (_, __) {
                      final glow = _glowController.value;
                      return GestureDetector(
                        onTap: () => _showDownloadSnack(context),
                        child: Container(
                          width: double.infinity,
                          height: 60,
                          decoration: BoxDecoration(
                            gradient: AppTheme.cyanGradient,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.neonCyan.withOpacity(0.4 + 0.3 * glow),
                                blurRadius: 20 + 20 * glow,
                                spreadRadius: 2 + 4 * glow,
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              '⬇️  DOWNLOAD CERTIFICATE',
                              style: AppTheme.labelLarge.copyWith(
                                fontSize: 15,
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ).animate(key: const ValueKey('cert_download')).fadeIn(delay: 1500.ms).shimmer(
                      delay: 1800.ms,
                      duration: 1200.ms,
                      color: AppTheme.neonCyan,
                    ),

                const SizedBox(height: 12),

                // Share
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GestureDetector(
                    onTap: () => _showDownloadSnack(context),
                    child: Container(
                      width: double.infinity,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppTheme.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: AppTheme.neonCyan.withOpacity(0.3)),
                      ),
                      child: Center(
                        child: Text(
                          '🔗  SHARE ACHIEVEMENT',
                          style: AppTheme.labelLarge.copyWith(
                            color: AppTheme.neonCyan,
                            fontSize: 14,
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ).animate(key: const ValueKey('cert_share')).fadeIn(delay: 1700.ms),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showDownloadSnack(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Certificate saved! 🎉',
            style: AppTheme.bodyLarge.copyWith(color: AppTheme.neonGreen)),
        backgroundColor: AppTheme.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

// ── Certificate Card ─────────────────────────────────────────────────────────
class _CertificateCard extends StatelessWidget {
  final QuizCategory category;
  final int score, total;
  final String grade;
  final bool stampVisible;

  const _CertificateCard({
    required this.category,
    required this.score,
    required this.total,
    required this.grade,
    required this.stampVisible,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF081220),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.neonCyan.withOpacity(0.5), width: 2),
        boxShadow: [
          BoxShadow(
              color: AppTheme.neonCyan.withOpacity(0.2),
              blurRadius: 30,
              spreadRadius: 5),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Stack(
          children: [
            // Background pattern
            Positioned.fill(
              child: CustomPaint(painter: _CertBgPainter()),
            ),

            Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  // Header bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        height: 2,
                        width: 40,
                        color: AppTheme.neonCyan.withOpacity(0.5),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: Text(
                          'CERTIFICATE OF COMPLETION',
                          style: AppTheme.bodyMedium.copyWith(
                            letterSpacing: 3,
                            fontSize: 11,
                            color: AppTheme.neonCyan,
                          ),
                        ),
                      ),
                      Container(
                        height: 2,
                        width: 40,
                        color: AppTheme.neonCyan.withOpacity(0.5),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Shield icon
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppTheme.neonCyan.withOpacity(0.1),
                      border: Border.all(
                          color: AppTheme.neonCyan.withOpacity(0.4), width: 2),
                    ),
                    child: const Icon(Icons.verified_user_rounded,
                        color: AppTheme.neonCyan, size: 36),
                  )
                      .animate(key: const ValueKey('cert_shield'))
                      .scale(
                        delay: 600.ms,
                        duration: 500.ms,
                        curve: Curves.elasticOut,
                        begin: const Offset(0, 0),
                      )
                      .fadeIn(delay: 500.ms),

                  const SizedBox(height: 16),

                  Text('THIS CERTIFIES THAT',
                      style: AppTheme.bodyMedium.copyWith(letterSpacing: 2)),

                  const SizedBox(height: 8),

                  Text(
                    'A CYBERSECURITY CHAMPION',
                    style: AppTheme.displayMedium.copyWith(
                      color: AppTheme.neonCyan,
                      fontSize: 20,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  Text(
                    'has successfully completed the',
                    style: AppTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 4),

                  Text(
                    '${category.title} Module',
                    style: AppTheme.titleLarge.copyWith(
                        color: category.accentColor),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  // Score + grade
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _InfoBlock(
                          label: 'SCORE',
                          value: '$score/$total',
                          color: AppTheme.neonGreen),
                      const SizedBox(width: 40),
                      _InfoBlock(
                          label: 'GRADE',
                          value: grade,
                          color: AppTheme.neonCyan),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Date
                  Text(
                    'Issued: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                    style: AppTheme.bodyMedium.copyWith(
                      fontSize: 12,
                      color: AppTheme.textSec.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),

            // Stamp overlay — bounces in
            if (stampVisible)
              Positioned(
                right: 20,
                bottom: 60,
                child: Transform.rotate(
                  angle: -0.2,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: AppTheme.neonGreen.withOpacity(0.8), width: 3),
                      color: AppTheme.neonGreen.withOpacity(0.1),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.verified_rounded,
                            color: AppTheme.neonGreen, size: 28),
                        Text(
                          'VERIFIED',
                          style: AppTheme.bodyMedium.copyWith(
                            color: AppTheme.neonGreen,
                            fontSize: 9,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                    .animate(key: const ValueKey('cert_stamp'))
                    .scale(
                      begin: const Offset(0, 0),
                      end: const Offset(1.15, 1.15),
                      duration: 300.ms,
                      curve: Curves.easeOut,
                    )
                    .then()
                    .scale(
                      begin: const Offset(1.15, 1.15),
                      end: const Offset(1.0, 1.0),
                      duration: 150.ms,
                    )
                    .fadeIn(duration: 200.ms),
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  final String label, value;
  final Color color;
  const _InfoBlock({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: AppTheme.displayMedium.copyWith(color: color, fontSize: 30)),
        Text(label,
            style: AppTheme.bodyMedium
                .copyWith(fontSize: 11, letterSpacing: 2)),
      ],
    );
  }
}

// ── Certificate Background Painter ──────────────────────────────────────────
class _CertBgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.neonCyan.withOpacity(0.03)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    // Corner decorations
    for (int i = 0; i < 4; i++) {
      final isRight = i % 2 == 1;
      final isBottom = i > 1;
      final cx = isRight ? size.width - 40.0 : 40.0;
      final cy = isBottom ? size.height - 40.0 : 40.0;

      for (int r = 10; r <= 40; r += 10) {
        canvas.drawCircle(Offset(cx, cy), r.toDouble(), paint);
      }
    }

    // Diagonal lines
    for (double x = -size.height; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x + size.height, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(_CertBgPainter old) => false;
}
