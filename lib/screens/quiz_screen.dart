import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../core/api_service.dart';
import '../core/progress_service.dart';
import '../core/sound_service.dart';
import '../core/theme.dart';
import '../core/widgets/game_button.dart';
import '../core/widgets/rooster_loading_widget.dart';
import '../models/category.dart';
import '../models/question.dart';
import 'summary_screen.dart';

class QuizScreen extends StatefulWidget {
  final String? difficulty;
  final int? categoryId;

  const QuizScreen({super.key, this.difficulty, this.categoryId});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  final _apiService = ApiService();

  late Future<List<Question>> _questionsFuture;
  late AnimationController _timerController;

  static const _totalSeconds = 15;

  List<Question> _questions = [];
  int _currentIndex = 0;
  String? _selectedAnswer;
  bool _isAnswered = false;
  int _correctCount = 0;
  int _previousBadgeCount = 0;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _timerController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: _totalSeconds),
    );
    _timerController.addListener(_onTimerTick);
    _timerController.addStatusListener(_onTimerComplete);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _initialized = true;
      _previousBadgeCount = context.read<ProgressService>().badges.length;
      final locale = context.locale.languageCode;
      _questionsFuture = _apiService.fetchQuestions(
        difficulty: widget.difficulty,
        categoryId: widget.categoryId,
        locale: locale,
      );
    }
  }

  @override
  void dispose() {
    _timerController.removeListener(_onTimerTick);
    _timerController.removeStatusListener(_onTimerComplete);
    _timerController.dispose();
    super.dispose();
  }

  void _onTimerTick() {
    setState(() {});
  }

  void _onTimerComplete(AnimationStatus status) {
    if (status == AnimationStatus.completed && !_isAnswered) {
      setState(() {
        _isAnswered = true;
      });
    }
  }

  void _startTimer() {
    _timerController.reset();
    _timerController.forward();
  }

  void _selectAnswer(String answer) {
    if (_isAnswered) return;
    _timerController.stop();

    final isCorrect = answer == _questions[_currentIndex].correctAnswer;
    if (isCorrect) {
      SoundService.playCorrect();
      _correctCount++;
      context.read<ProgressService>().addCorrectAnswer();
    } else {
      SoundService.playWrong();
    }

    setState(() {
      _selectedAnswer = answer;
      _isAnswered = true;
    });
  }

  void _nextQuestion() {
    SoundService.playPop();
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _isAnswered = false;
      });
      _startTimer();
    } else {
      final categoryName = widget.categoryId != null
          ? TriviaCategory.all
                .firstWhere((c) => c.id == widget.categoryId)
                .key
                .tr()
          : 'random'.tr();
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => SummaryScreen(
            score: _correctCount,
            previousBadgeCount: _previousBadgeCount,
            category: categoryName,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text('app_title'.tr())),
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.gradientBg),
        child: FutureBuilder<List<Question>>(
          future: _questionsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const RoosterLoadingWidget();
            }
            if (snapshot.hasError) {
              final isNoInternet = snapshot.error.toString().contains(
                'NO_INTERNET',
              );
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/rooster.png',
                        width: 100,
                        height: 100,
                        opacity: const AlwaysStoppedAnimation(0.7),
                      ),
                      const SizedBox(height: 20),
                      Icon(
                        isNoInternet
                            ? Icons.wifi_off_rounded
                            : Icons.cloud_off,
                        size: 40,
                        color: Colors.white38,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        isNoInternet ? 'no_internet'.tr() : 'error_loading_questions'.tr(),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: () => setState(() {
                          _questionsFuture = _apiService.fetchQuestions(
                            difficulty: widget.difficulty,
                            categoryId: widget.categoryId,
                            locale: context.locale.languageCode,
                          );
                        }),
                        icon: const Icon(Icons.refresh),
                        label: Text('retry'.tr()),
                      ),
                    ],
                  ),
                ),
              );
            }
            _questions = snapshot.data!;
            if (!_timerController.isAnimating && !_isAnswered) {
              WidgetsBinding.instance.addPostFrameCallback((_) => _startTimer());
            }
            return _buildQuiz();
          },
        ),
      ),
    );
  }

  Widget _buildQuiz() {
    final question = _questions[_currentIndex];

    return SafeArea(
      child: Column(
        children: [
          _timerBar(),
          _progressBar(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: [
                _QuestionCard(question: question),
                const SizedBox(height: 20),
                ...question.shuffledAnswers.map(
                  (answer) => GameButton(
                    text: answer,
                    isCorrect: answer == question.correctAnswer,
                    isSelected: _selectedAnswer == answer,
                    isAnswered: _isAnswered,
                    onTap: () => _selectAnswer(answer),
                  ),
                ),
              ],
            ),
          ),
          if (_isAnswered)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: _nextQuestion,
                  icon: Icon(
                    _currentIndex < _questions.length - 1
                        ? Icons.arrow_forward_rounded
                        : Icons.home_rounded,
                  ),
                  label: Text(
                    _currentIndex < _questions.length - 1
                        ? 'next_question'.tr()
                        : 'done'.tr(),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _timerBar() {
    final elapsed = _timerController.value;
    final remaining = 1.0 - elapsed;

    Color barColor;
    if (remaining > 2.0 / 3.0) {
      barColor = AppTheme.neonGreen;
    } else if (remaining > 1.0 / 3.0) {
      barColor = const Color(0xFFFFEB3B);
    } else {
      barColor = AppTheme.brightRed;
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(6),
        child: AnimatedBuilder(
          animation: _timerController,
          builder: (context, _) {
            return LinearProgressIndicator(
              value: remaining,
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.1),
              valueColor: AlwaysStoppedAnimation(barColor),
            );
          },
        ),
      ),
    );
  }

  Widget _progressBar() {
    final total = _questions.length;
    final current = _currentIndex + 1;

    Color? badgeColor;
    String? label;
    if (widget.difficulty != null) {
      switch (widget.difficulty) {
        case 'easy':
          badgeColor = const Color(0xFF39FF14);
          label = 'easy'.tr();
          break;
        case 'medium':
          badgeColor = const Color(0xFFFFB300);
          label = 'medium'.tr();
          break;
        case 'hard':
          badgeColor = const Color(0xFFFF1744);
          label = 'hard'.tr();
          break;
      }
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                'question_of'.tr(
                  namedArgs: {
                    'current': current.toString(),
                    'total': total.toString(),
                  },
                ),
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              if (badgeColor != null) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: badgeColor, width: 1),
                  ),
                  child: Text(
                    label!,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: badgeColor,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ],
            ],
          ),
          Icon(Icons.quiz_outlined, color: Colors.white54, size: 20),
        ],
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  final Question question;
  const _QuestionCard({required this.question});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: AppTheme.cardDecoration(),
      child: Text(
        question.question,
        style: Theme.of(
          context,
        ).textTheme.titleLarge?.copyWith(height: 1.5, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    );
  }
}
