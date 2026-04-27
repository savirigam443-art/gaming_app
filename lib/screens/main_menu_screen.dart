import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});
  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen>
    with TickerProviderStateMixin {
  late AnimationController _floatController;
  late AnimationController _pulseController;
  late AnimationController _bgController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat(reverse: true);

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _floatController.dispose();
    _pulseController.dispose();
    _bgController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.bgGradient),
        child: Stack(
          children: [
            // Animated grid background
            AnimatedBuilder(
              animation: _bgController,
              builder: (_, __) => CustomPaint(
                painter: _GridPainter(_bgController.value),
                size: MediaQuery.of(context).size,
              ),
            ),

            // Floating cyber icons (drawn with custom painter to avoid key conflicts)
            AnimatedBuilder(
              animation: _floatController,
              builder: (_, __) => CustomPaint(
                painter: _FloatingIconsPainter(_floatController.value),
                size: MediaQuery.of(context).size,
              ),
            ),

            // Main content
            SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 60),
                  _buildLogoSection(),
                  const Spacer(),
                  _buildMenuButtons(context),
                  const SizedBox(height: 60),
                  _buildStatsRow(),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoSection() {
    return Column(
      children: [
        AnimatedBuilder(
          animation: _floatController,
          builder: (_, __) => Transform.translate(
            offset: Offset(0, -8 * _floatController.value),
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppTheme.neonCyan.withOpacity(0.3),
                    AppTheme.bgDeep.withOpacity(0.1),
                  ],
                ),
                boxShadow: AppTheme.cyanGlow(blur: 30),
              ),
              child: const _SmallShieldWidget(),
            ),
          ),
        )
            .animate(key: const ValueKey('shield'))
            .fadeIn(duration: 600.ms)
            .scale(begin: const Offset(0.5, 0.5), curve: Curves.elasticOut),

        const SizedBox(height: 20),

        Text('CYBERQUIZ', style: AppTheme.displayLarge)
            .animate(key: const ValueKey('title'))
            .fadeIn(delay: 300.ms)
            .shimmer(delay: 800.ms, duration: 1200.ms, color: AppTheme.neonCyan),

        const SizedBox(height: 8),

        Text(
          'Test your cybersecurity knowledge',
          style: AppTheme.bodyMedium.copyWith(letterSpacing: 2),
        ).animate(key: const ValueKey('subtitle')).fadeIn(delay: 500.ms),
      ],
    );
  }

  Widget _buildMenuButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _pulseController,
            builder: (_, __) {
              final scale = 1.0 + 0.025 * _pulseController.value;
              return Transform.scale(
                scale: scale,
                child: _CyberButton(
                  label: '▶  START QUIZ',
                  gradient: AppTheme.cyanGradient,
                  glowColor: AppTheme.neonCyan,
                  onTap: () => Navigator.pushNamed(context, '/categories'),
                ),
              );
            },
          ).animate(key: const ValueKey('btn_start')).fadeIn(delay: 700.ms).slideY(begin: 0.5),

          const SizedBox(height: 16),

          _CyberButton(
            label: '📊  LEADERBOARD',
            gradient: const LinearGradient(
              colors: [AppTheme.surface, AppTheme.bgCard],
            ),
            glowColor: AppTheme.neonCyan,
            textColor: AppTheme.neonCyan,
            onTap: () => _showComingSoon(context, 'Leaderboard'),
          ).animate(key: const ValueKey('btn_lead')).fadeIn(delay: 900.ms).slideY(begin: 0.5),

          const SizedBox(height: 16),

          _CyberButton(
            label: '⚙️  SETTINGS',
            gradient: const LinearGradient(
              colors: [AppTheme.surface, AppTheme.bgCard],
            ),
            glowColor: AppTheme.neonCyan,
            textColor: AppTheme.neonCyan,
            onTap: () => _showComingSoon(context, 'Settings'),
          ).animate(key: const ValueKey('btn_settings')).fadeIn(delay: 1100.ms).slideY(begin: 0.5),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _StatBadge(label: 'QUESTIONS', value: '50'),
        _divider(),
        _StatBadge(label: 'CATEGORIES', value: '5'),
        _divider(),
        _StatBadge(label: 'LEVELS', value: '3'),
      ],
    ).animate(key: const ValueKey('stats')).fadeIn(delay: 1300.ms);
  }

  Widget _divider() => Container(
        height: 30,
        width: 1,
        color: AppTheme.neonCyan.withOpacity(0.3),
        margin: const EdgeInsets.symmetric(horizontal: 24),
      );

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature — Coming Soon!',
            style: AppTheme.bodyLarge.copyWith(color: AppTheme.neonCyan)),
        backgroundColor: AppTheme.surface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

// ── Reusable Cyber Button ────────────────────────────────────────────────────
class _CyberButton extends StatelessWidget {
  final String label;
  final LinearGradient gradient;
  final Color glowColor;
  final Color? textColor;
  final VoidCallback onTap;

  const _CyberButton({
    required this.label,
    required this.gradient,
    required this.glowColor,
    this.textColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 58,
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: glowColor.withOpacity(0.4), blurRadius: 16, spreadRadius: 1),
          ],
          border: Border.all(color: glowColor.withOpacity(0.4), width: 1),
        ),
        child: Center(
          child: Text(
            label,
            style: AppTheme.labelLarge.copyWith(
              color: textColor ?? AppTheme.bgDeep,
              fontSize: 16,
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Stat Badge ───────────────────────────────────────────────────────────────
class _StatBadge extends StatelessWidget {
  final String label, value;
  const _StatBadge({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value,
            style: AppTheme.displayMedium.copyWith(
              color: AppTheme.neonCyan,
              fontSize: 28,
            )),
        Text(label,
            style: AppTheme.bodyMedium.copyWith(
              fontSize: 11,
              letterSpacing: 2,
            )),
      ],
    );
  }
}

// ── Small Shield Widget ──────────────────────────────────────────────────────
class _SmallShieldWidget extends StatelessWidget {
  const _SmallShieldWidget();
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _SmallShieldPainter(),
      size: const Size(80, 80),
    );
  }
}

class _SmallShieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final path = Path();
    path.moveTo(cx, cy - 36);
    path.cubicTo(cx + 26, cy - 36, cx + 36, cy - 12, cx + 36, cy);
    path.cubicTo(cx + 36, cy + 22, cx + 17, cy + 31, cx, cy + 38);
    path.cubicTo(cx - 17, cy + 31, cx - 36, cy + 22, cx - 36, cy);
    path.cubicTo(cx - 36, cy - 12, cx - 26, cy - 36, cx, cy - 36);
    path.close();

    canvas.drawPath(
        path,
        Paint()
          ..color = AppTheme.neonCyan.withOpacity(0.2)
          ..style = PaintingStyle.fill);
    canvas.drawPath(
        path,
        Paint()
          ..color = AppTheme.neonCyan
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5);

    final ckPaint = Paint()
      ..color = AppTheme.neonCyan
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    final ckPath = Path()
      ..moveTo(cx - 10, cy + 2)
      ..lineTo(cx - 3, cy + 9)
      ..lineTo(cx + 12, cy - 8);
    canvas.drawPath(ckPath, ckPaint);
  }

  @override
  bool shouldRepaint(_SmallShieldPainter old) => false;
}

// ── Grid Background Painter ──────────────────────────────────────────────────
class _GridPainter extends CustomPainter {
  final double t;
  _GridPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.neonCyan.withOpacity(0.04)
      ..strokeWidth = 0.5;

    const spacing = 40.0;
    final offset = (t * spacing) % spacing;

    for (double x = -spacing + offset; x < size.width + spacing; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = -spacing + offset; y < size.height + spacing; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => old.t != t;
}

// ── Floating Icons Painter (avoids widget key conflicts) ─────────────────────
class _FloatingIconsPainter extends CustomPainter {
  final double t;
  static const _icons = [
    ('🔐', 0.10, 0.15, 0.0),
    ('🌐', 0.80, 0.10, 0.3),
    ('💻', 0.05, 0.60, 0.6),
    ('⚠️', 0.88, 0.55, 0.2),
    ('🛡️', 0.15, 0.82, 0.8),
    ('🔒', 0.75, 0.80, 0.5),
    ('📡', 0.50, 0.05, 0.7),
    ('🦠', 0.90, 0.35, 0.4),
    ('🪙', 0.40, 0.88, 0.15),
    ('₿',  0.65, 0.22, 0.55),
    ('🔗', 0.22, 0.42, 0.9),
  ];

  _FloatingIconsPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    for (final (emoji, x, y, phase) in _icons) {
      final yOffset = sin((t + phase) * pi) * 12;
      final opacity = (0.25 + 0.35 * sin((t + phase) * pi * 2)).clamp(0.0, 1.0);

      final tp = TextPainter(
        text: TextSpan(
          text: emoji,
          style: TextStyle(fontSize: 26, color: Colors.white.withOpacity(opacity)),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      tp.paint(
        canvas,
        Offset(x * size.width, y * size.height + yOffset),
      );
    }
  }

  @override
  bool shouldRepaint(_FloatingIconsPainter old) => old.t != t;
}
