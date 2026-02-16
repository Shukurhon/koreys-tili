import 'dart:math';
import 'package:flutter/material.dart';
import '../../data/hangul_data.dart';
import '../../data/words_data.dart';
import '../../models/quiz_question.dart';
import '../../theme/app_theme.dart';

class QuizPlayScreen extends StatefulWidget {
  final String category;
  final String title;

  const QuizPlayScreen({
    super.key,
    required this.category,
    required this.title,
  });

  @override
  State<QuizPlayScreen> createState() => _QuizPlayScreenState();
}

class _QuizPlayScreenState extends State<QuizPlayScreen> {
  late List<QuizQuestion> _questions;
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedAnswer;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    _questions = _generateQuestions();
  }

  List<QuizQuestion> _generateQuestions() {
    final random = Random();
    final List<QuizQuestion> questions = [];

    if (widget.category == 'alphabet' || widget.category == 'mixed') {
      final allLetters = [...HangulData.vowels, ...HangulData.consonants];
      allLetters.shuffle(random);
      final selected = allLetters.take(widget.category == 'mixed' ? 5 : 10);

      for (final letter in selected) {
        final correctAnswer = letter.romanization;
        final wrongAnswers = allLetters
            .where((l) => l.romanization != correctAnswer)
            .map((l) => l.romanization)
            .toList()
          ..shuffle(random);

        final options = [correctAnswer, ...wrongAnswers.take(3)]..shuffle(random);
        questions.add(QuizQuestion(
          question: '"${letter.character}" harfining talaffuzi qanday?',
          options: options,
          correctIndex: options.indexOf(correctAnswer),
          category: 'alphabet',
        ));
      }
    }

    if (widget.category == 'words' || widget.category == 'mixed') {
      final allWords = WordsData.words.toList()..shuffle(random);
      final selected = allWords.take(widget.category == 'mixed' ? 5 : 10);

      for (final word in selected) {
        final correctAnswer = word.uzbek;
        final wrongAnswers = allWords
            .where((w) => w.uzbek != correctAnswer)
            .map((w) => w.uzbek)
            .toList()
          ..shuffle(random);

        final options = [correctAnswer, ...wrongAnswers.take(3)]..shuffle(random);
        questions.add(QuizQuestion(
          question: '"${word.korean}" so\'zining tarjimasi nima?',
          options: options,
          correctIndex: options.indexOf(correctAnswer),
          category: 'words',
        ));
      }
    }

    questions.shuffle(random);
    return questions;
  }

  void _onAnswerSelected(int index) {
    if (_answered) return;
    setState(() {
      _selectedAnswer = index;
      _answered = true;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedAnswer = null;
        _answered = false;
      });
    } else {
      _showResult();
    }
  }

  void _showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Natija', textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$_score / ${_questions.length}',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryBlue,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _getResultMessage(),
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Orqaga'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _questions = _generateQuestions();
                _currentIndex = 0;
                _score = 0;
                _selectedAnswer = null;
                _answered = false;
              });
            },
            child: const Text('Qayta boshlash'),
          ),
        ],
      ),
    );
  }

  String _getResultMessage() {
    final percentage = _score / _questions.length;
    if (percentage == 1.0) return 'Ajoyib! Mukammal natija!';
    if (percentage >= 0.8) return 'Juda yaxshi! Davom eting!';
    if (percentage >= 0.6) return 'Yaxshi! Biroz mashq qiling.';
    if (percentage >= 0.4) return 'Yomon emas, lekin ko\'proq o\'rganing.';
    return 'Ko\'proq mashq qilishingiz kerak!';
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: const Center(child: Text('Savollar topilmadi')),
      );
    }

    final question = _questions[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '${_currentIndex + 1}/${_questions.length}',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LinearProgressIndicator(
              value: (_currentIndex + 1) / _questions.length,
              backgroundColor: Colors.grey.shade200,
              valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryBlue),
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                question.question,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 24),
            ...List.generate(question.options.length, (index) {
              Color bgColor = Colors.white;
              Color borderColor = Colors.grey.shade300;
              Color textColor = AppTheme.darkText;

              if (_answered) {
                if (index == question.correctIndex) {
                  bgColor = const Color(0xFFE8F5E9);
                  borderColor = const Color(0xFF4CAF50);
                  textColor = const Color(0xFF2E7D32);
                } else if (index == _selectedAnswer) {
                  bgColor = const Color(0xFFFFEBEE);
                  borderColor = const Color(0xFFF44336);
                  textColor = const Color(0xFFC62828);
                }
              } else if (index == _selectedAnswer) {
                borderColor = AppTheme.primaryBlue;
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
                      child: Text(
                        question.options[index],
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: textColor,
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }),
            const Spacer(),
            if (_answered)
              ElevatedButton(
                onPressed: _nextQuestion,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: Text(
                  _currentIndex < _questions.length - 1
                      ? 'Keyingi savol'
                      : 'Natijani ko\'rish',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
