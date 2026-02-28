import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/game_state.dart';
import '../../theme/app_theme.dart';
import '../../data/levels_data.dart';
import '../../data/models/game_models.dart';

class LevelScreen extends StatefulWidget {
  const LevelScreen({super.key});
  @override
  State<LevelScreen> createState() => _LevelScreenState();
}

class _LevelScreenState extends State<LevelScreen> with TickerProviderStateMixin {
  late GameLevel _level;
  int _currentSubStage = 0;
  int _currentQuestion = 0;
  int _correctCount = 0;
  int _totalAnswered = 0;
  bool _answered = false;
  String? _selectedAnswer;
  bool _isCorrect = false;
  final TextEditingController _mathCtrl = TextEditingController();
  bool _showCelebration = false;
  late AnimationController _feedbackAnim;
  bool _levelComplete = false;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _feedbackAnim = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      final levelId = ModalRoute.of(context)!.settings.arguments as int;
      _level = allLevels.firstWhere((l) => l.id == levelId);
      context.read<GameState>().resetSession();
      _initialized = true;
    }
  }

  @override
  void dispose() {
    _feedbackAnim.dispose();
    _mathCtrl.dispose();
    super.dispose();
  }

  Question get _currentQ => _level.subStages[_currentSubStage].questions[_currentQuestion];
  double get _overallProgress {
    int total = _level.totalQuestions;
    int done = 0;
    for (int s = 0; s < _currentSubStage; s++) done += _level.subStages[s].questions.length;
    done += _currentQuestion;
    return total > 0 ? done / total : 0;
  }

  void _submitAnswer(String answer) {
    if (_answered) return;
    setState(() {
      _answered = true;
      _selectedAnswer = answer;
      _isCorrect = answer.trim().toLowerCase() == _currentQ.answer.trim().toLowerCase();
      _totalAnswered++;
      if (_isCorrect) _correctCount++;
    });
    context.read<GameState>().completeQuestion(_isCorrect, 10 + _currentQ.difficulty * 5);
    _feedbackAnim.forward(from: 0);
    if (_isCorrect) { setState(() => _showCelebration = true); Future.delayed(const Duration(seconds: 1), () { if (mounted) setState(() => _showCelebration = false); }); }
  }

  void _next() {
    setState(() {
      _answered = false;
      _selectedAnswer = null;
      _mathCtrl.clear();
      if (_currentQuestion < _level.subStages[_currentSubStage].questions.length - 1) {
        _currentQuestion++;
      } else if (_currentSubStage < _level.subStages.length - 1) {
        _currentSubStage++;
        _currentQuestion = 0;
      } else {
        _levelComplete = true;
        context.read<GameState>().completeLevel(_level.id, _correctCount, _totalAnswered);
        _showCelebration = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_levelComplete) return _buildCompletionScreen();
    return Scaffold(
      body: Stack(children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [_level.color.withValues(alpha: 0.15), AppTheme.bgDark],
              begin: Alignment.topCenter, end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: Column(children: [
              _buildTopBar(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    _buildSubStageLabel(),
                    const SizedBox(height: 20),
                    _buildQuestionCard(),
                    const SizedBox(height: 20),
                    _buildAnswerArea(),
                    if (_answered) ...[
                      const SizedBox(height: 20),
                      _buildFeedback(),
                      const SizedBox(height: 16),
                      _buildNextButton(),
                    ],
                  ]),
                ),
              ),
            ]),
          ),
        ),
        if (_showCelebration) _buildCelebrationOverlay(),
      ]),
    );
  }

  Widget _buildTopBar() {
    final gs = context.watch<GameState>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(children: [
        IconButton(
          icon: const Icon(Icons.close, color: AppTheme.textSecondary),
          onPressed: () => _showExitDialog(),
        ),
        Expanded(
          child: Column(children: [
            Text(_level.title, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _level.color)),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: _overallProgress,
                minHeight: 6,
                backgroundColor: AppTheme.bgCardLight,
                valueColor: AlwaysStoppedAnimation(_level.color),
              ),
            ),
          ]),
        ),
        const SizedBox(width: 12),
        if (gs.comboCount >= 2)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(gradient: AppTheme.fireGradient, borderRadius: BorderRadius.circular(12)),
            child: Text('🔥 ${gs.comboCount}x', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
          ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(12)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.star, color: AppTheme.xpGold, size: 16),
            const SizedBox(width: 4),
            Text('+${gs.sessionXp}', style: const TextStyle(color: AppTheme.xpGold, fontWeight: FontWeight.w700, fontSize: 13)),
          ]),
        ),
      ]),
    );
  }

  Widget _buildSubStageLabel() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: _level.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        'Stage ${_currentSubStage + 1}: ${_level.subStages[_currentSubStage].title}',
        style: TextStyle(color: _level.color, fontWeight: FontWeight.w600, fontSize: 14),
      ),
    );
  }

  Widget _buildQuestionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _level.color.withValues(alpha: 0.2)),
        boxShadow: [BoxShadow(color: _level.color.withValues(alpha: 0.08), blurRadius: 20)],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(color: AppTheme.bgCardLight, borderRadius: BorderRadius.circular(8)),
            child: Text('Q${_currentQuestion + 1}/${_level.subStages[_currentSubStage].questions.length}',
                style: const TextStyle(color: AppTheme.textMuted, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
          const Spacer(),
          Row(children: List.generate(_currentQ.difficulty, (_) => const Icon(Icons.bolt, size: 14, color: AppTheme.accentOrange))),
        ]),
        const SizedBox(height: 16),
        Text(_currentQ.question, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.white, height: 1.5)),
        if (_currentQ.codeSnippet != null) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFF0D1117), borderRadius: BorderRadius.circular(10)),
            child: Text(_currentQ.codeSnippet!, style: const TextStyle(fontFamily: 'monospace', color: AppTheme.primaryCyan, fontSize: 14)),
          ),
        ],
        if (_currentQ.hint != null && !_answered) ...[
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () => _showHint(),
            icon: const Icon(Icons.lightbulb_outline, size: 16, color: AppTheme.accentYellow),
            label: const Text('Show Hint', style: TextStyle(color: AppTheme.accentYellow, fontSize: 13)),
          ),
        ],
      ]),
    );
  }

  Widget _buildAnswerArea() {
    switch (_currentQ.type) {
      case ChallengeType.mcq:
      case ChallengeType.visualMatch:
        return Column(
          children: (_currentQ.options ?? []).map((opt) {
            final selected = _selectedAnswer == opt;
            final correct = opt == _currentQ.answer;
            Color bgColor = AppTheme.bgCard;
            Color borderColor = Colors.white.withValues(alpha: 0.08);
            if (_answered) {
              if (correct) { bgColor = AppTheme.success.withValues(alpha: 0.15); borderColor = AppTheme.success; }
              else if (selected) { bgColor = AppTheme.error.withValues(alpha: 0.15); borderColor = AppTheme.error; }
            }
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GestureDetector(
                onTap: _answered ? null : () => _submitAnswer(opt),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: borderColor, width: _answered && (correct || selected) ? 2 : 1),
                  ),
                  child: Row(children: [
                    Expanded(child: Text(opt, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500))),
                    if (_answered && correct) const Icon(Icons.check_circle, color: AppTheme.success, size: 22),
                    if (_answered && selected && !correct) const Icon(Icons.cancel, color: AppTheme.error, size: 22),
                  ]),
                ),
              ),
            );
          }).toList(),
        );
      case ChallengeType.mathSolve:
      case ChallengeType.codeFill:
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(16)),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: _mathCtrl,
                enabled: !_answered,
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
                decoration: InputDecoration(
                  hintText: _currentQ.type == ChallengeType.codeFill ? 'Type your code...' : 'Type your answer...',
                  border: InputBorder.none,
                ),
              ),
            ),
            if (!_answered)
              Container(
                decoration: BoxDecoration(gradient: AppTheme.primaryGradient, borderRadius: BorderRadius.circular(12)),
                child: IconButton(
                  icon: const Icon(Icons.send, color: Colors.white),
                  onPressed: () => _submitAnswer(_mathCtrl.text),
                ),
              ),
          ]),
        );
    }
  }

  Widget _buildFeedback() {
    return _FeedbackAnimWidget(
      listenable: _feedbackAnim,
      builder: (ctx, child) => Transform.scale(
        scale: 0.8 + 0.2 * _feedbackAnim.value,
        child: Opacity(opacity: _feedbackAnim.value, child: child),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: (_isCorrect ? AppTheme.success : AppTheme.error).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: (_isCorrect ? AppTheme.success : AppTheme.error).withValues(alpha: 0.4)),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Icon(_isCorrect ? Icons.celebration : Icons.info_outline, color: _isCorrect ? AppTheme.success : AppTheme.error),
            const SizedBox(width: 8),
            Text(_isCorrect ? 'Correct! 🎉' : 'Not quite!', style: TextStyle(
              fontSize: 17, fontWeight: FontWeight.w700, color: _isCorrect ? AppTheme.success : AppTheme.error)),
          ]),
          const SizedBox(height: 8),
          Text(_currentQ.explanation, style: const TextStyle(color: AppTheme.textSecondary, fontSize: 14, height: 1.5)),
          if (!_isCorrect) ...[
            const SizedBox(height: 8),
            Text('Answer: ${_currentQ.answer}', style: const TextStyle(color: AppTheme.primaryCyan, fontWeight: FontWeight.w600)),
          ],
        ]),
      ),
    );
  }

  Widget _buildNextButton() {
    return SizedBox(
      width: double.infinity, height: 52,
      child: Container(
        decoration: BoxDecoration(
          gradient: AppTheme.primaryGradient,
          borderRadius: BorderRadius.circular(14),
        ),
        child: ElevatedButton(
          onPressed: _next,
          style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
          child: const Text('Continue →', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }

  Widget _buildCompletionScreen() {
    final gs = context.watch<GameState>();
    final accuracy = _totalAnswered > 0 ? _correctCount / _totalAnswered : 0.0;
    final stars = accuracy >= 0.9 ? 3 : (accuracy >= 0.7 ? 2 : (accuracy >= 0.5 ? 1 : 0));
    return Scaffold(
      body: Stack(children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [_level.color.withValues(alpha: 0.2), AppTheme.bgDark], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(32),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('Level Complete!', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, color: _level.color)),
                  const SizedBox(height: 8),
                  Text(_level.title, style: const TextStyle(fontSize: 20, color: AppTheme.textSecondary)),
                  const SizedBox(height: 28),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) =>
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(Icons.star, size: 48, color: i < stars ? AppTheme.starActive : AppTheme.starInactive),
                    ),
                  )),
                  const SizedBox(height: 28),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(color: AppTheme.bgCard, borderRadius: BorderRadius.circular(20)),
                    child: Column(children: [
                      _resultRow('Correct', '$_correctCount / $_totalAnswered', AppTheme.success),
                      const SizedBox(height: 12),
                      _resultRow('Accuracy', '${(accuracy * 100).toStringAsFixed(0)}%', AppTheme.primaryCyan),
                      const SizedBox(height: 12),
                      _resultRow('XP Earned', '+${gs.sessionXp}', AppTheme.xpGold),
                    ]),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity, height: 54,
                    child: Container(
                      decoration: BoxDecoration(gradient: AppTheme.primaryGradient, borderRadius: BorderRadius.circular(16)),
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushReplacementNamed(context, '/journey'),
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.transparent, shadowColor: Colors.transparent),
                        child: const Text('Back to Map', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () { setState(() { _currentSubStage = 0; _currentQuestion = 0; _correctCount = 0; _totalAnswered = 0; _levelComplete = false; _answered = false; _selectedAnswer = null; }); gs.resetSession(); },
                    child: Text('Replay Level', style: TextStyle(color: _level.color, fontWeight: FontWeight.w600)),
                  ),
                ]),
              ),
            ),
          ),
        ),
        if (_showCelebration) _buildCelebrationOverlay(),
      ]),
    );
  }

  Widget _resultRow(String label, String value, Color color) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(color: AppTheme.textMuted, fontSize: 15)),
      Text(value, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 17)),
    ]);
  }

  void _showHint() {
    showModalBottomSheet(context: context, backgroundColor: AppTheme.bgCard, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Icon(Icons.lightbulb, color: AppTheme.accentYellow, size: 36),
        const SizedBox(height: 12),
        Text(_currentQ.hint ?? '', style: const TextStyle(color: AppTheme.textSecondary, fontSize: 16), textAlign: TextAlign.center),
        const SizedBox(height: 20),
      ])));
  }

  void _showExitDialog() {
    showDialog(context: context, builder: (_) => AlertDialog(
      backgroundColor: AppTheme.bgCard,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text('Quit Level?', style: TextStyle(color: Colors.white)),
      content: const Text('Your progress in this level will be lost.', style: TextStyle(color: AppTheme.textMuted)),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Stay', style: TextStyle(color: AppTheme.primaryCyan))),
        TextButton(onPressed: () { Navigator.pop(context); Navigator.pop(context); }, child: const Text('Quit', style: TextStyle(color: AppTheme.error))),
      ],
    ));
  }
  Widget _buildCelebrationOverlay() {
    return Positioned.fill(
      child: IgnorePointer(
        child: Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 600),
            builder: (ctx, val, _) => Opacity(
              opacity: (1 - val).clamp(0.0, 1.0),
              child: Transform.scale(
                scale: 0.5 + val * 1.5,
                child: const Text('🎉', style: TextStyle(fontSize: 80)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FeedbackAnimWidget extends AnimatedWidget {
  final Widget? child;
  final Widget Function(BuildContext, Widget?) builder;
  const _FeedbackAnimWidget({required super.listenable, required this.builder, this.child});
  @override
  Widget build(BuildContext context) => builder(context, child);
}
