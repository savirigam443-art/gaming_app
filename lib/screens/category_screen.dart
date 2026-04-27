import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../data/quiz_data.dart';
import '../models/category.dart';
import '../theme/app_theme.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});
  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen>
    with TickerProviderStateMixin {
  late AnimationController _bgController;
  int? _tappedIndex;

  @override
  void initState() {
    super.initState();
    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _bgController.dispose();
    super.dispose();
  }

  void _onCardTap(int index, QuizCategory category) async {
    setState(() => _tappedIndex = index);
    await Future.delayed(400.ms);
    if (mounted) {
      Navigator.pushNamed(context, '/quiz', arguments: category);
      await Future.delayed(200.ms);
      setState(() => _tappedIndex = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.bgGradient),
        child: Stack(
          children: [
            // Animated network nodes background
            AnimatedBuilder(
              animation: _bgController,
              builder: (_, __) => CustomPaint(
                painter: _NetworkPainter(_bgController.value),
                size: MediaQuery.of(context).size,
              ),
            ),

            SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(context),
                  const SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                      itemCount: quizCategories.length,
                      itemBuilder: (context, index) {
                        final category = quizCategories[index];
                        final isTapped = _tappedIndex == index;

                        return AnimatedScale(
                          scale: isTapped ? 0.94 : 1.0,
                          duration: 200.ms,
                          curve: Curves.easeOutBack,
                          child: _CategoryCard(
                            key: ValueKey('cat_$index'),
                            category: category,
                            index: index,
                            onTap: () => _onCardTap(index, category),
                          ),
                        )
                            .animate(key: ValueKey('anim_cat_$index'))
                            .fadeIn(
                              delay: Duration(milliseconds: 200 + index * 130),
                              duration: 500.ms,
                            )
                            .slideX(
                              begin: -0.2,
                              delay: Duration(milliseconds: 200 + index * 130),
                              duration: 500.ms,
                              curve: Curves.easeOutCubic,
                            );
                      },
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

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: AppTheme.glassCard(borderColor: AppTheme.neonCyan),
              child: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: AppTheme.neonCyan, size: 18),
            ),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('SELECT', style: AppTheme.bodyMedium.copyWith(letterSpacing: 4)),
              Text('CATEGORY', style: AppTheme.displayMedium),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: AppTheme.glassCard(borderColor: AppTheme.neonGold),
            child: Text(
              '5 MODULES',
              style: AppTheme.bodyMedium.copyWith(
                color: AppTheme.neonGold,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Category Card ────────────────────────────────────────────────────────────
class _CategoryCard extends StatefulWidget {
  final QuizCategory category;
  final int index;
  final VoidCallback onTap;

  const _CategoryCard({
    super.key,
    required this.category,
    required this.index,
    required this.onTap,
  });

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard>
    with TickerProviderStateMixin {
  late AnimationController _iconController;
  late AnimationController _coinSpinController;

  bool get _isCrypto => widget.category.id == 'crypto';

  @override
  void initState() {
    super.initState();
    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    // Continuous coin spin for crypto card
    _coinSpinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _iconController.dispose();
    _coinSpinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cat = widget.category;
    final color = cat.accentColor;

    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(
          color: AppTheme.bgCard,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: color.withOpacity(0.3), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(_isCrypto ? 0.18 : 0.12),
              blurRadius: _isCrypto ? 28 : 20,
              spreadRadius: 1,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Stack(
            children: [
              // Gradient overlay (extra shimmer for crypto)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: _isCrypto
                          ? [
                              AppTheme.neonGold.withOpacity(0.10),
                              const Color(0xFFFF8C00).withOpacity(0.05),
                              Colors.transparent,
                            ]
                          : [
                              color.withOpacity(0.08),
                              Colors.transparent,
                            ],
                    ),
                  ),
                ),
              ),

              // ── Crypto card: animated blockchain graph strip ───────
              if (_isCrypto)
                Positioned(
                  right: 100,
                  top: 0,
                  bottom: 0,
                  width: 140,
                  child: AnimatedBuilder(
                    animation: _coinSpinController,
                    builder: (_, __) => CustomPaint(
                      painter: _MiniChartPainter(_coinSpinController.value),
                    ),
                  ),
                ),

              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    // ── Icon Box ────────────────────────────────────
                    AnimatedBuilder(
                      animation: _iconController,
                      builder: (_, __) => Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.12 + 0.05 * _iconController.value),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: color.withOpacity(0.4 + 0.3 * _iconController.value),
                            width: 1.5,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: color.withOpacity(
                                  (_isCrypto ? 0.5 : 0.3) * _iconController.value),
                              blurRadius: _isCrypto ? 24 : 16,
                            ),
                          ],
                        ),
                        child: _isCrypto
                            // ── Spinning coin painter for crypto ──
                            ? AnimatedBuilder(
                                animation: _coinSpinController,
                                builder: (_, __) => CustomPaint(
                                  painter: _CoinPainter(_coinSpinController.value),
                                  size: const Size(72, 72),
                                ),
                              )
                            // ── Emoji for all other categories ─────
                            : Center(
                                child: Transform.scale(
                                  scale: 1.0 + 0.08 * _iconController.value,
                                  child: Text(
                                    cat.emoji,
                                    style: const TextStyle(fontSize: 34),
                                  ),
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(width: 20),

                    // ── Text content ────────────────────────────────
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title row: show coin icon inline for crypto
                          Row(
                            children: [
                              Flexible(
                                child: Text(cat.title, style: AppTheme.titleLarge),
                              ),
                              if (_isCrypto) ...[
                                const SizedBox(width: 6),
                                AnimatedBuilder(
                                  animation: _iconController,
                                  builder: (_, __) => Text(
                                    '🪙',
                                    style: TextStyle(
                                      fontSize: 16 + 2 * _iconController.value,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(cat.subtitle, style: AppTheme.bodyMedium),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              _Chip(
                                label: '${cat.questions.length} Qs',
                                color: color,
                              ),
                              const SizedBox(width: 8),
                              _Chip(label: 'MCQ', color: color),
                              const SizedBox(width: 8),
                              if (_isCrypto)
                                _Chip(label: '₿ WEB3', color: color)
                              else
                                _Chip(label: '10 min', color: color),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // ── Arrow ───────────────────────────────────────
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.15),
                        shape: BoxShape.circle,
                        border: Border.all(color: color.withOpacity(0.4)),
                      ),
                      child: Icon(Icons.arrow_forward_rounded, color: color, size: 18),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Chip ─────────────────────────────────────────────────────────────────────
class _Chip extends StatelessWidget {
  final String label;
  final Color color;
  const _Chip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: AppTheme.bodyMedium.copyWith(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// ── Spinning Coin Painter ────────────────────────────────────────────────────
class _CoinPainter extends CustomPainter {
  final double t; // 0→1 full rotation value
  _CoinPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width * 0.38;

    // Coin perspective squish (simulates 3D flip)
    final squish = cos(t * 2 * pi).abs();
    final coinW = r * 2 * squish.clamp(0.15, 1.0);
    final coinH = r * 2;

    // Determine face colour based on squish phase
    final isFront = cos(t * 2 * pi) >= 0;

    // Shadow / glow
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, cy + 4), width: coinW + 10, height: coinH + 10),
      Paint()..color = AppTheme.neonGold.withOpacity(0.15),
    );

    // Coin body gradient
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: isFront
          ? [const Color(0xFFFFE566), AppTheme.neonGold, const Color(0xFFB8860B)]
          : [const Color(0xFFC9A800), const Color(0xFF8B6914), const Color(0xFFFFD700)],
    ).createShader(Rect.fromCenter(center: Offset(cx, cy), width: coinW, height: coinH));

    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, cy), width: coinW, height: coinH),
      Paint()..shader = gradient,
    );

    // Coin rim
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, cy), width: coinW, height: coinH),
      Paint()
        ..color = AppTheme.neonGold.withOpacity(0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );

    // Bitcoin ₿ symbol (only when facing front and wide enough)
    if (isFront && squish > 0.4) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: '₿',
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: r * 0.9,
            fontWeight: FontWeight.w900,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      textPainter.paint(
        canvas,
        Offset(cx - textPainter.width / 2, cy - textPainter.height / 2),
      );
    }

    // Edge lines (coin ridges)
    if (squish < 0.3) {
      for (int i = -3; i <= 3; i++) {
        final y = cy + i * (coinH / 8);
        canvas.drawLine(
          Offset(cx - coinW / 2, y),
          Offset(cx + coinW / 2, y),
          Paint()
            ..color = AppTheme.neonGold.withOpacity(0.25)
            ..strokeWidth = 0.8,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_CoinPainter old) => old.t != t;
}

// ── Mini Price Chart Painter (animated for crypto card background) ───────────
class _MiniChartPainter extends CustomPainter {
  final double t;
  static final _points = [0.7, 0.45, 0.6, 0.3, 0.5, 0.2, 0.55, 0.35, 0.65, 0.4, 0.75];

  _MiniChartPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    if (_points.length < 2) return;

    // Animate by revealing more of the line over time
    final visibleCount = (_points.length * (0.4 + 0.6 * t)).ceil().clamp(2, _points.length);
    final pts = _points.sublist(0, visibleCount);

    final path = Path();
    final fillPath = Path();

    for (int i = 0; i < pts.length; i++) {
      final x = i / (_points.length - 1) * size.width;
      final y = pts[i] * size.height;
      if (i == 0) {
        path.moveTo(x, y);
        fillPath.moveTo(x, size.height);
        fillPath.lineTo(x, y);
      } else {
        // Smooth bezier
        final prevX = (i - 1) / (_points.length - 1) * size.width;
        final prevY = pts[i - 1] * size.height;
        final cpX = (prevX + x) / 2;
        path.cubicTo(cpX, prevY, cpX, y, x, y);
        fillPath.cubicTo(cpX, prevY, cpX, y, x, y);
      }
    }

    // Fill under the chart
    fillPath.lineTo((pts.length - 1) / (_points.length - 1) * size.width, size.height);
    fillPath.close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppTheme.neonGold.withOpacity(0.18),
            AppTheme.neonGold.withOpacity(0.0),
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    // Chart line
    canvas.drawPath(
      path,
      Paint()
        ..color = AppTheme.neonGold.withOpacity(0.55)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Current price dot (last point)
    final lastX = (pts.length - 1) / (_points.length - 1) * size.width;
    final lastY = pts.last * size.height;
    canvas.drawCircle(
      Offset(lastX, lastY),
      4,
      Paint()..color = AppTheme.neonGold,
    );
    canvas.drawCircle(
      Offset(lastX, lastY),
      7,
      Paint()
        ..color = AppTheme.neonGold.withOpacity(0.3)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
  }

  @override
  bool shouldRepaint(_MiniChartPainter old) => old.t != t;
}

// ── Network Painter ─────────────────────────────────────────────────────────
class _NetworkPainter extends CustomPainter {
  final double t;
  static final _rng = Random(7);
  static final _nodes = List.generate(
    12,
    (i) => Offset(_rng.nextDouble(), _rng.nextDouble()),
  );

  _NetworkPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final nodePaint = Paint()
      ..color = AppTheme.neonCyan.withOpacity(0.15)
      ..style = PaintingStyle.fill;

    final linePaint = Paint()
      ..color = AppTheme.neonCyan.withOpacity(0.06)
      ..strokeWidth = 0.8;

    final scaled = _nodes
        .map((n) => Offset(
              n.dx * size.width + sin(t * pi * 2 + n.dy * 5) * 20,
              n.dy * size.height + cos(t * pi * 2 + n.dx * 5) * 20,
            ))
        .toList();

    // Draw connections
    for (int i = 0; i < scaled.length; i++) {
      for (int j = i + 1; j < scaled.length; j++) {
        final dist = (scaled[i] - scaled[j]).distance;
        if (dist < size.width * 0.35) {
          canvas.drawLine(scaled[i], scaled[j], linePaint);
        }
      }
    }

    // Draw nodes
    for (final node in scaled) {
      canvas.drawCircle(node, 4, nodePaint);
      canvas.drawCircle(
        node,
        4,
        Paint()
          ..color = AppTheme.neonCyan.withOpacity(0.3)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }
  }

  @override
  bool shouldRepaint(_NetworkPainter old) => old.t != t;
}
