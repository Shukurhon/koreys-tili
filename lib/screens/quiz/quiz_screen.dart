import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'quiz_play_screen.dart';

class QuizScreen extends StatelessWidget {
  const QuizScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Viktorina'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Bo\'limni tanlang:',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),
            _buildQuizCard(
              context,
              title: 'Alifbo testi',
              subtitle: 'Hangul harflarini bilasizmi?',
              icon: Icons.abc,
              color: AppTheme.primaryRed,
              category: 'alphabet',
            ),
            const SizedBox(height: 12),
            _buildQuizCard(
              context,
              title: 'So\'zlar testi',
              subtitle: 'So\'zlarni tarjima qiling',
              icon: Icons.book,
              color: AppTheme.primaryBlue,
              category: 'words',
            ),
            const SizedBox(height: 12),
            _buildQuizCard(
              context,
              title: 'Aralash test',
              subtitle: 'Barcha mavzulardan',
              icon: Icons.shuffle,
              color: const Color(0xFFE65100),
              category: 'mixed',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required String category,
  }) {
    return Material(
      elevation: 2,
      borderRadius: BorderRadius.circular(16),
      color: Colors.white,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => QuizPlayScreen(category: category, title: title),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
              Icon(Icons.play_circle_fill, color: color, size: 36),
            ],
          ),
        ),
      ),
    );
  }
}
