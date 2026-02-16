import 'package:flutter/material.dart';
import '../../models/letter.dart';
import '../../theme/app_theme.dart';
import '../../services/tts_service.dart';

class LetterDetailScreen extends StatelessWidget {
  final Letter letter;

  const LetterDetailScreen({super.key, required this.letter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${letter.character} harfi'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: letter.isVowel
                    ? AppTheme.primaryRed.withValues(alpha: 0.1)
                    : AppTheme.primaryBlue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Center(
                child: Text(
                  letter.character,
                  style: TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.bold,
                    color: letter.isVowel
                        ? AppTheme.primaryRed
                        : AppTheme.primaryBlue,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            IconButton(
              onPressed: () => TtsService.speak(letter.character),
              icon: const Icon(Icons.volume_up),
              color: letter.isVowel ? AppTheme.primaryRed : AppTheme.primaryBlue,
              iconSize: 32,
              tooltip: 'Tinglash',
            ),
            const SizedBox(height: 20),
            _buildInfoCard(
              context,
              icon: Icons.text_fields,
              title: 'Romanizatsiya',
              value: letter.romanization,
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              context,
              icon: Icons.record_voice_over,
              title: 'Talaffuz',
              value: letter.pronunciation,
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              context,
              icon: Icons.lightbulb_outline,
              title: 'Misol',
              value: '${letter.example} — ${letter.exampleMeaning}',
            ),
            const SizedBox(height: 12),
            _buildInfoCard(
              context,
              icon: Icons.category,
              title: 'Turi',
              value: letter.isVowel ? 'Unli (모음)' : 'Undosh (자음)',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryBlue, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
