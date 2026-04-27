import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/category.dart';
import '../models/question.dart';
import '../theme/app_theme.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final QuizCategory category;
  const QuizScreen({super.key, required this.category});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _answered = false;
  bool _showCorrectOverlay = false;
  bool _showWrongOverlay = false;

  late AnimationController _timerController;
  late AnimationController _agentController;
  late AnimationController _progressController;
  late AnimationController _shakeController;

  // For re-triggering card animation
  int _cardKey = 0;

  @override
  void initState() {
    super.initState();
    _timerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && !_answered) {
          _onAnswer(-1); // timeout = wrong
        }
      })
      ..forward();

    _agentController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
      value: 0,
    );

    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _timerController.dispose();
    _agentController.dispose();
    _progressController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  QuizQuestion get _currentQuestion =>
      widget.category.questions[_currentIndex];

  int get _totalQuestions => widget.category.questions.length;

  void _onAnswer(int optionIndex) async {
    if (_answered) return;
    setState(() {
      _selectedOption = optionIndex;
      _answered = true;
    });
    _timerController.stop();

    final isCorrect = optionIndex == _currentQuestion.correctIndex;

    if (isCorrect) {
      _score++;
      setState(() => _showCorrectOverlay = true);
    } else {
      setState(() => _showWrongOverlay = true);
      _shakeController.forward(from: 0);
    }

    await Future.delayed(2200.ms);
    if (!mounted) return;

    setState(() {
      _showCorrectOverlay = false;
      _showWrongOverlay = false;
    });

    if (_currentIndex < _totalQuestions - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _answered = false;
        _cardKey++;
      });
      _progressController.animateTo(
        (_currentIndex) / _totalQuestions,
        duration: 400.ms,
        curve: Curves.easeInOut,
      );
      _timerController.value = 0;
      _timerController.forward();
    } else {
      // Quiz complete
      _progressController.animateTo(1.0, duration: 400.ms);
      await Future.delayed(500.ms);
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ResultScreen(
              score: _score,
              total: _totalQuestions,
              category: widget.category,
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = _currentQuestion;
    final accent = widget.category.accentColor;

    return AnimatedBuilder(
      animation: _shakeController,
      builder: (context, child) {
        final shake = _showWrongOverlay
            ? Offset(
                6 * (1 - _shakeController.value) * _shakeOffset(_shakeController.value),
                0,
              )
            : Offset.zero;
        return Transform.translate(offset: shake, child: child);
      },
      child: Scaffold(
        body: Stack(
          children: [
            // Background
            Container(decoration: const BoxDecoration(gradient: AppTheme.bgGradient)),

            SafeArea(
              child: Column(
                children: [
                  _buildTopBar(accent),
                  _buildTimerAndProgress(accent),
                  _buildAgentSection(),
                  Expanded(child: _buildQuestionArea(question, accent)),
                ],
              ),
            ),

            // Overlays
            if (_showCorrectOverlay)
              _CorrectOverlay(key: ValueKey('correct_$_currentIndex')),
            if (_showWrongOverlay)
              _WrongOverlay(key: ValueKey('wrong_$_currentIndex')),
          ],
        ),
      ),
    );
  }

  double _shakeOffset(double t) {
    return (t < 0.1
        ? 1
        : t < 0.2
            ? -1
            : t < 0.3
                ? 1
                : t < 0.4
                    ? -1
                    : t < 0.5
                        ? 0.8
                        : t < 0.6
                            ? -0.8
                            : t < 0.7
                                ? 0.5
                                : t < 0.8
                                    ? -0.5
                                    : 0);
  }

  Widget _buildTopBar(Color accent) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _showQuitDialog(),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: AppTheme.glassCard(borderColor: accent),
              child: Icon(Icons.close_rounded, color: accent, size: 18),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.category.title,
                    style: AppTheme.bodyMedium
                        .copyWith(color: accent, letterSpacing: 1)),
                Text(
                  'Question ${_currentIndex + 1} of $_totalQuestions',
                  style: AppTheme.titleLarge.copyWith(fontSize: 16),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: AppTheme.glassCard(borderColor: AppTheme.neonGreen),
            child: Row(
              children: [
                const Icon(Icons.star_rounded, color: AppTheme.neonGreen, size: 18),
                const SizedBox(width: 4),
                Text('$_score',
                    style: AppTheme.titleLarge.copyWith(
                      color: AppTheme.neonGreen,
                      fontSize: 20,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerAndProgress(Color accent) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          // Timer circle
          AnimatedBuilder(
            animation: _timerController,
            builder: (_, __) => SizedBox(
              width: 52,
              height: 52,
              child: CustomPaint(
                painter: _TimerPainter(
                  progress: 1 - _timerController.value,
                  color: _timerController.value > 0.67
                      ? AppTheme.danger
                      : _timerController.value > 0.33
                          ? AppTheme.warning
                          : accent,
                ),
                child: Center(
                  child: Text(
                    '${((1 - _timerController.value) * 30).ceil()}',
                    style: AppTheme.titleLarge.copyWith(fontSize: 16),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 14),

          // Progress bar
          Expanded(
            child: AnimatedBuilder(
              animation: _progressController,
              builder: (_, __) => ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  height: 8,
                  color: AppTheme.surface,
                  child: FractionallySizedBox(
                    widthFactor: (_progressController.value +
                        (_currentIndex) / _totalQuestions)
                        .clamp(0.0, 1.0),
                    alignment: Alignment.centerLeft,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [accent, accent.withOpacity(0.7)],
                        ),
                        boxShadow: [
                          BoxShadow(
                              color: accent.withOpacity(0.5), blurRadius: 6),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAgentSection() {
    return AnimatedBuilder(
      animation: _agentController,
      builder: (_, __) => Transform.translate(
        offset: Offset(0, -6 * _agentController.value),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: SizedBox(
            height: 90,
            child: CustomPaint(
              painter: _CyberAgentPainter(_agentController.value),
              size: const Size(90, 90),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestionArea(QuizQuestion question, Color accent) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Column(
        key: ValueKey(_cardKey),
        children: [
          // Question card — slides up
          Container(
            padding: const EdgeInsets.all(22),
            decoration: AppTheme.glassCard(borderColor: accent),
            child: Text(
              question.question,
              style: AppTheme.bodyLarge.copyWith(
                height: 1.5,
                color: AppTheme.textPrim,
              ),
              textAlign: TextAlign.center,
            ),
          )
              .animate(key: const ValueKey('q_card'))
              .slideY(begin: 0.6, duration: 400.ms, curve: Curves.easeOutCubic)
              .fadeIn(duration: 300.ms),

          const SizedBox(height: 20),

          // Answer buttons — staggered fade in
          ...List.generate(question.options.length, (i) {
            final isSelected = _selectedOption == i;
            final isCorrect = i == question.correctIndex;
            Color borderColor;
            Color bgColor;
            if (_answered) {
              if (isCorrect) {
                borderColor = AppTheme.neonGreen;
                bgColor = AppTheme.neonGreen.withOpacity(0.15);
              } else if (isSelected) {
                borderColor = AppTheme.danger;
                bgColor = AppTheme.danger.withOpacity(0.15);
              } else {
                borderColor = AppTheme.neonCyan.withOpacity(0.2);
                bgColor = Colors.transparent;
              }
            } else {
              borderColor = accent.withOpacity(0.3);
              bgColor = Colors.transparent;
            }

            return GestureDetector(
              onTap: () => _onAnswer(i),
              child: AnimatedContainer(
                duration: 250.ms,
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: borderColor, width: 1.5),
                  boxShadow: isSelected && _answered
                      ? [BoxShadow(color: borderColor.withOpacity(0.3), blurRadius: 12)]
                      : null,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: borderColor.withOpacity(0.15),
                        border: Border.all(color: borderColor, width: 1.5),
                      ),
                      child: Center(
                        child: Text(
                          String.fromCharCode(65 + i),
                          style: AppTheme.bodyMedium
                              .copyWith(color: borderColor, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        question.options[i],
                        style: AppTheme.bodyLarge.copyWith(fontSize: 16),
                      ),
                    ),
                    if (_answered && isCorrect)
                      const Icon(Icons.check_circle_rounded,
                          color: AppTheme.neonGreen, size: 22),
                    if (_answered && isSelected && !isCorrect)
                      const Icon(Icons.cancel_rounded,
                          color: AppTheme.danger, size: 22),
                  ],
                ),
              ),
            )
                .animate(key: ValueKey('opt_${_cardKey}_$i'))
                .fadeIn(
                  delay: Duration(milliseconds: 400 + i * 120),
                  duration: 300.ms,
                )
                .slideX(
                  begin: 0.1,
                  delay: Duration(milliseconds: 400 + i * 120),
                  duration: 300.ms,
                );
          }),
        ],
      ),
    );
  }

  void _showQuitDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppTheme.bgCard,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: AppTheme.neonCyan.withOpacity(0.3))),
        title: Text('QUIT QUIZ?', style: AppTheme.titleLarge),
        content: Text('Your progress will be lost.',
            style: AppTheme.bodyMedium),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('CONTINUE',
                style: AppTheme.bodyLarge.copyWith(color: AppTheme.neonGreen)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.popUntil(context, ModalRoute.withName('/menu'));
            },
            child: Text('QUIT',
                style: AppTheme.bodyLarge.copyWith(color: AppTheme.danger)),
          ),
        ],
      ),
    );
  }
}

// ── Timer Painter ────────────────────────────────────────────────────────────
class _TimerPainter extends CustomPainter {
  final double progress;
  final Color color;
  _TimerPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    // Background circle
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppTheme.surface
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4,
    );

    // Progress arc
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -3.14159 / 2,
      2 * 3.14159 * progress,
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_TimerPainter old) =>
      old.progress != progress || old.color != color;
}

// ── Cyber Agent Painter ──────────────────────────────────────────────────────
class _CyberAgentPainter extends CustomPainter {
  final double t;
  _CyberAgentPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final glowPaint = Paint()
      ..color = AppTheme.neonCyan.withOpacity(0.2 + 0.1 * t)
      ..style = PaintingStyle.fill;

    // Glow aura
    canvas.drawCircle(Offset(cx, cy - 5), 38 + t * 4, glowPaint);

    // Body (hexagon-ish)
    final bodyPath = Path();
    bodyPath.addRRect(RRect.fromRectAndRadius(
      Rect.fromCenter(center: Offset(cx, cy + 8), width: 44, height: 52),
      const Radius.circular(12),
    ));
    canvas.drawPath(bodyPath,
        Paint()..color = AppTheme.bgMid.withOpacity(0.9)..style = PaintingStyle.fill);
    canvas.drawPath(bodyPath,
        Paint()
          ..color = AppTheme.neonCyan.withOpacity(0.7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);

    // Head
    canvas.drawCircle(
        Offset(cx, cy - 22),
        20,
        Paint()
          ..color = AppTheme.bgCard
          ..style = PaintingStyle.fill);
    canvas.drawCircle(
        Offset(cx, cy - 22),
        20,
        Paint()
          ..color = AppTheme.neonCyan.withOpacity(0.8)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2);

    // Eyes (visor)
    final eyePaint = Paint()..color = AppTheme.neonCyan.withOpacity(0.9 + 0.1 * t);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(cx, cy - 22), width: 28, height: 9),
        const Radius.circular(5),
      ),
      eyePaint,
    );

    // Antenna
    canvas.drawLine(
      Offset(cx, cy - 42 + t * 2),
      Offset(cx, cy - 42 - 8 + t * 2),
      Paint()
        ..color = AppTheme.neonCyan
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(
        Offset(cx, cy - 50 + t * 2),
        4,
        Paint()
          ..color = AppTheme.neonCyan.withOpacity(0.6 + 0.4 * t)
          ..style = PaintingStyle.fill);

    // Chest circuit lines
    for (int i = 0; i < 3; i++) {
      canvas.drawLine(
        Offset(cx - 14, cy + i * 8),
        Offset(cx + 14, cy + i * 8),
        Paint()
          ..color = AppTheme.neonCyan.withOpacity(0.3)
          ..strokeWidth = 1,
      );
    }
  }

  @override
  bool shouldRepaint(_CyberAgentPainter old) => old.t != t;
}

// ── Correct Answer Overlay ───────────────────────────────────────────────────
class _CorrectOverlay extends StatelessWidget {
  const _CorrectOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Container(
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Green shield flash
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.neonGreen.withOpacity(0.15),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.neonGreen.withOpacity(0.4),
                      blurRadius: 60,
                      spreadRadius: 20,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.verified_user_rounded,
                  color: AppTheme.neonGreen,
                  size: 70,
                ),
              )
                  .animate(key: const ValueKey('correct_shield'))
                  .scale(
                    begin: const Offset(0, 0),
                    end: const Offset(1, 1),
                    duration: 400.ms,
                    curve: Curves.elasticOut,
                  )
                  .fadeIn(duration: 200.ms),

              const SizedBox(height: 20),

              Text(
                '✅ CORRECT!',
                style: AppTheme.displayMedium.copyWith(color: AppTheme.neonGreen),
              ).animate(key: const ValueKey('correct_text')).fadeIn(delay: 300.ms).slideY(begin: 0.3),

              Text(
                'System Protected 🛡️',
                style: AppTheme.bodyLarge.copyWith(
                  color: AppTheme.neonGreen.withOpacity(0.8),
                ),
              ).animate(key: const ValueKey('correct_sub')).fadeIn(delay: 450.ms),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Wrong Answer Overlay ─────────────────────────────────────────────────────
class _WrongOverlay extends StatelessWidget {
  const _WrongOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Container(
          color: AppTheme.danger.withOpacity(0.08),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Red warning icon
              Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.danger.withOpacity(0.15),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.danger.withOpacity(0.4),
                      blurRadius: 60,
                      spreadRadius: 20,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.gpp_bad_rounded,
                  color: AppTheme.danger,
                  size: 70,
                ),
              )
                  .animate(key: const ValueKey('wrong_shield'))
                  .scale(
                    begin: const Offset(0, 0),
                    end: const Offset(1, 1),
                    duration: 300.ms,
                    curve: Curves.elasticOut,
                  )
                  .fadeIn(duration: 200.ms),

              const SizedBox(height: 20),

              Text(
                '❌ WRONG!',
                style: AppTheme.displayMedium.copyWith(color: AppTheme.danger),
              ).animate(key: const ValueKey('wrong_text')).fadeIn(delay: 200.ms),

              Text(
                'System Under Attack ⚠️',
                style: AppTheme.bodyLarge.copyWith(
                  color: AppTheme.danger.withOpacity(0.8),
                ),
              ).animate(key: const ValueKey('wrong_sub')).fadeIn(delay: 350.ms),
            ],
          ),
        ),
      ),
    );
  }
}
