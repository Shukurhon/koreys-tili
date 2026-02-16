import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../models/lesson.dart';
import '../models/exercise.dart';
import '../models/teaching_card.dart';
import '../models/user_progress.dart';
import '../services/progress_service.dart';
import '../services/settings_service.dart';
import '../services/tts_service.dart';

class LessonPlayScreen extends StatefulWidget {
  final Lesson lesson;
  final UserProgress progress;

  const LessonPlayScreen({
    super.key,
    required this.lesson,
    required this.progress,
  });

  @override
  State<LessonPlayScreen> createState() => _LessonPlayScreenState();
}

class _LessonPlayScreenState extends State<LessonPlayScreen>
    with SingleTickerProviderStateMixin {
  // Teaching phase
  bool _isTeachingPhase = true;
  int _teachingIndex = 0;

  // Exercise phase
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedAnswer;
  bool _answered = false;
  int _earnedXP = 0;
  late AnimationController _xpAnimController;
  late Animation<double> _xpAnimation;
  bool _showXpPopup = false;

  // Har mashq uchun aralashtilgan variantlar
  List<List<String>> _shuffledOptions = [];

  List<TeachingCard> get teachingCards => widget.lesson.teachingCards;
  List<Exercise> get exercises => widget.lesson.exercises;

  @override
  void initState() {
    super.initState();
    _isTeachingPhase = teachingCards.isNotEmpty;
    _prepareShuffledOptions();
    _xpAnimController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _xpAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _xpAnimController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _xpAnimController.dispose();
    super.dispose();
  }

  void _prepareShuffledOptions() {
    if (exercises.isEmpty) {
      _shuffledOptions = [];
      return;
    }
    _shuffledOptions = exercises.map((ex) {
      final options = List<String>.from(ex.options);
      options.shuffle();
      return options;
    }).toList();
  }

  // ==================== TEACHING METHODS ====================

  void _nextTeachingCard() {
    if (_teachingIndex < teachingCards.length - 1) {
      setState(() => _teachingIndex++);
    } else {
      setState(() => _isTeachingPhase = false);
    }
  }

  void _prevTeachingCard() {
    if (_teachingIndex > 0) {
      setState(() => _teachingIndex--);
    }
  }

  // ==================== EXERCISE METHODS ====================

  void _onAnswerSelected(int index) {
    if (_answered) return;

    final exercise = exercises[_currentIndex];
    final options = _shuffledOptions[_currentIndex];
    final isCorrect = options[index] == exercise.correctAnswer;

    setState(() {
      _selectedAnswer = index;
      _answered = true;
    });

    if (isCorrect) {
      _score++;
      _earnedXP += 10;
      ProgressService.addXP(widget.progress, 10);
      setState(() => _showXpPopup = true);
      _xpAnimController.forward(from: 0).then((_) {
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) setState(() => _showXpPopup = false);
        });
      });
    } else {
      ProgressService.loseHeart(widget.progress);
    }
  }

  void _nextExercise() {
    if (_currentIndex < exercises.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _answered = false;
      });
    } else {
      _showResult();
    }
  }

  void _showResult() async {
    final isComplete = _score >= (exercises.length * 0.6).ceil();

    // Natijani saqlash
    widget.progress.lessonScores['${widget.lesson.id}'] =
        '$_score/${exercises.length}';

    if (isComplete) {
      await ProgressService.completeLesson(widget.progress, widget.lesson.id);
    } else {
      await ProgressService.saveProgress(widget.progress);
    }

    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Column(
          children: [
            Icon(
              isComplete ? Icons.emoji_events : Icons.refresh,
              color: isComplete ? const Color(0xFFFFB300) : Colors.grey,
              size: 56,
            ),
            const SizedBox(height: 8),
            Text(
              isComplete ? 'Tabriklaymiz!' : 'Qayta urinib ko\'ring',
              textAlign: TextAlign.center,
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$_score / ${exercises.length}',
              style: const TextStyle(
                fontSize: 42,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryBlue,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF8E1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: Color(0xFFFFB300), size: 20),
                  const SizedBox(width: 4),
                  Text(
                    '+$_earnedXP XP',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF8F00),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            if (isComplete)
              const Text(
                'Dars muvaffaqiyatli tugatildi!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15),
              )
            else
              const Text(
                '60% dan yuqori to\'plang darsni tugatish uchun.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15),
              ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.favorite, color: AppTheme.primaryRed, size: 18),
                const SizedBox(width: 4),
                Text(
                  '${widget.progress.hearts} yurak qoldi',
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                // 1-darsdan keyin baho so'rash
                if (isComplete &&
                    widget.lesson.id == 1 &&
                    !widget.progress.hasRatedApp) {
                  _showRateDialog();
                } else {
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Davom etish'),
            ),
          ),
        ],
      ),
    );
  }

  void _showRateDialog() async {
    await SettingsService.loadPlayStoreUrl();
    final storeUrl = SettingsService.playStoreUrl;

    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Column(
          children: [
            Text('⭐', style: TextStyle(fontSize: 48)),
            SizedBox(height: 8),
            Text(
              'Ilovamiz yoqdimi?',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
        content: const Text(
          'Agar ilova yoqqan bo\'lsa, Play Market\'da 5 yulduz qo\'yib, boshqalarga ham yordam bering!',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Keyinroq'),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              widget.progress.hasRatedApp = true;
              await ProgressService.saveProgress(widget.progress);

              // Admin qo'ygan Play Store URL bor bo'lsa ochish
              if (storeUrl.isNotEmpty) {
                final uri = Uri.parse(storeUrl);
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri, mode: LaunchMode.externalApplication);
                }
              } else {
                // Fallback: in_app_review
                final inAppReview = InAppReview.instance;
                if (await inAppReview.isAvailable()) {
                  await inAppReview.requestReview();
                }
              }

              if (mounted) {
                Navigator.of(ctx).pop();
                Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.star, size: 20),
            label: const Text('Baho berish'),
          ),
        ],
      ),
    );
  }

  // ==================== BUILD ====================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson.title),
        actions: [
          if (!_isTeachingPhase) ...[
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Row(
                children: [
                  const Icon(Icons.favorite, color: Colors.white, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.progress.hearts}',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Text(
                  '${_currentIndex + 1}/${exercises.length}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ] else
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${_teachingIndex + 1}/${teachingCards.length}',
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: _isTeachingPhase
          ? _buildTeachingPhase()
          : exercises.isEmpty
              ? const Center(
                  child: Text('Bu darsda mashqlar mavjud emas',
                      style: TextStyle(fontSize: 16)))
              : _buildExercisePhase(),
    );
  }

  // ==================== TEACHING UI ====================

  Widget _buildTeachingPhase() {
    final card = teachingCards[_teachingIndex];
    final progressValue = (_teachingIndex + 1) / teachingCards.length;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progressValue,
              backgroundColor: Colors.grey.shade200,
              valueColor:
                  const AlwaysStoppedAnimation<Color>(Color(0xFF4CAF50)),
              minHeight: 8,
            ),
          ),
          const SizedBox(height: 8),

          // Phase label
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF4CAF50).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.menu_book, color: Color(0xFF4CAF50), size: 16),
                SizedBox(width: 6),
                Text(
                  'O\'rganish bosqichi',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2E7D32),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Teaching Card
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Korean text (large)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryBlue.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Text(
                            card.korean,
                            style: const TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          IconButton(
                            onPressed: () => TtsService.speak(card.korean),
                            icon: const Icon(Icons.volume_up),
                            color: AppTheme.primaryBlue,
                            iconSize: 28,
                            tooltip: 'Tinglash',
                          ),
                          if (card.romanization != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              card.romanization!,
                              style: TextStyle(
                                fontSize: 18,
                                color: AppTheme.primaryBlue,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Uzbek translation
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8E1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.translate,
                              color: Color(0xFFFF8F00), size: 22),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              card.uzbek,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Explanation
                    if (card.explanation != null) ...[
                      const SizedBox(height: 16),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8F5E9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(Icons.lightbulb,
                                color: Color(0xFF4CAF50), size: 22),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                card.explanation!,
                                style: const TextStyle(
                                  fontSize: 15,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Navigation buttons
          Row(
            children: [
              if (_teachingIndex > 0)
                Expanded(
                  child: OutlinedButton(
                    onPressed: _prevTeachingCard,
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: const BorderSide(color: AppTheme.primaryBlue),
                    ),
                    child: const Text('Oldingi',
                        style: TextStyle(fontSize: 16)),
                  ),
                ),
              if (_teachingIndex > 0) const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: _nextTeachingCard,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    backgroundColor:
                        _teachingIndex == teachingCards.length - 1
                            ? const Color(0xFF4CAF50)
                            : AppTheme.primaryBlue,
                  ),
                  child: Text(
                    _teachingIndex == teachingCards.length - 1
                        ? 'Mashqni boshlash'
                        : 'Keyingi',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ==================== EXERCISE UI ====================

  Widget _buildExercisePhase() {
    final exercise = exercises[_currentIndex];

    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Progress bar
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (_currentIndex + 1) / exercises.length,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                      AppTheme.primaryBlue),
                  minHeight: 8,
                ),
              ),
              const SizedBox(height: 8),

              // XP earned
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Icon(Icons.star, color: Color(0xFFFFB300), size: 16),
                  const SizedBox(width: 4),
                  Text(
                    '+$_earnedXP XP',
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFF8F00),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Exercise type label
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: _getExerciseTypeColor(exercise.type)
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _getExerciseTypeLabel(exercise.type),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _getExerciseTypeColor(exercise.type),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 16),

              // Question
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      exercise.question,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    if (exercise.type == ExerciseType.koreanToUzbek)
                      IconButton(
                        onPressed: () {
                          try {
                            final koreanText = exercise.question
                                .replaceAll(RegExp(r'["\u201C\u201D]'), '')
                                .split(' ')
                                .where((w) => RegExp(r'[\uAC00-\uD7AF\u3131-\u3163\u1100-\u11FF]').hasMatch(w))
                                .join(' ');
                            if (koreanText.isNotEmpty) {
                              TtsService.speak(koreanText);
                            }
                          } catch (_) {
                            TtsService.speak(exercise.question);
                          }
                        },
                        icon: const Icon(Icons.volume_up),
                        color: AppTheme.primaryBlue,
                        iconSize: 24,
                        tooltip: 'Tinglash',
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Options (aralashtilgan)
              ...List.generate(_shuffledOptions[_currentIndex].length, (index) {
                final currentOptions = _shuffledOptions[_currentIndex];
                final isCorrect =
                    currentOptions[index] == exercise.correctAnswer;
                Color bgColor = Colors.white;
                Color borderColor = Colors.grey.shade300;
                Color textColor = AppTheme.darkText;
                IconData? trailingIcon;

                if (_answered) {
                  if (isCorrect) {
                    bgColor = const Color(0xFFE8F5E9);
                    borderColor = const Color(0xFF4CAF50);
                    textColor = const Color(0xFF2E7D32);
                    trailingIcon = Icons.check_circle;
                  } else if (index == _selectedAnswer) {
                    bgColor = const Color(0xFFFFEBEE);
                    borderColor = const Color(0xFFF44336);
                    textColor = const Color(0xFFC62828);
                    trailingIcon = Icons.cancel;
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Material(
                    color: bgColor,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => _onAnswerSelected(index),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: borderColor, width: 2),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                currentOptions[index],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: textColor,
                                ),
                              ),
                            ),
                            if (trailingIcon != null)
                              Icon(trailingIcon, color: borderColor, size: 24),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),

              const Spacer(),

              // Next button
              if (_answered)
                ElevatedButton(
                  onPressed: _nextExercise,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    _currentIndex < exercises.length - 1
                        ? 'Keyingi'
                        : 'Natijani ko\'rish',
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
            ],
          ),
        ),

        // XP popup animation
        if (_showXpPopup)
          Positioned(
            top: 100,
            left: 0,
            right: 0,
            child: Center(
              child: ScaleTransition(
                scale: _xpAnimation,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFB300),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFB300).withValues(alpha: 0.4),
                        blurRadius: 16,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Text(
                    '+10 XP',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Color _getExerciseTypeColor(ExerciseType type) {
    switch (type) {
      case ExerciseType.koreanToUzbek:
        return AppTheme.primaryBlue;
      case ExerciseType.uzbekToKorean:
        return AppTheme.primaryRed;
      case ExerciseType.multipleChoice:
        return const Color(0xFF2E7D32);
      case ExerciseType.matchPairs:
        return const Color(0xFFE65100);
    }
  }

  String _getExerciseTypeLabel(ExerciseType type) {
    switch (type) {
      case ExerciseType.koreanToUzbek:
        return 'Koreyscha \u2192 O\'zbekcha';
      case ExerciseType.uzbekToKorean:
        return 'O\'zbekcha \u2192 Koreyscha';
      case ExerciseType.multipleChoice:
        return 'To\'g\'ri javobni tanlang';
      case ExerciseType.matchPairs:
        return 'Juftlikni toping';
    }
  }
}
