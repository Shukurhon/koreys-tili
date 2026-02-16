import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../models/user_progress.dart';
import '../models/lesson.dart';
import '../services/lesson_service.dart';
import '../services/progress_service.dart';
import '../services/auth_service.dart';
import '../services/settings_service.dart';
import 'lesson_play_screen.dart';

class LessonPathScreen extends StatefulWidget {
  final UserProgress progress;
  final VoidCallback onProgressChanged;

  const LessonPathScreen({
    super.key,
    required this.progress,
    required this.onProgressChanged,
  });

  @override
  State<LessonPathScreen> createState() => _LessonPathScreenState();
}

class _LessonPathScreenState extends State<LessonPathScreen> {
  List<Lesson> _lessons = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadLessons();
  }

  Future<void> _loadLessons() async {
    final lessons = await LessonService.getAllLessons();
    if (mounted) {
      setState(() {
        _lessons = lessons;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Streak
                  Row(
                    children: [
                      const Icon(Icons.local_fire_department,
                          color: Color(0xFFFF9800), size: 28),
                      const SizedBox(width: 4),
                      Text(
                        '${widget.progress.streak}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFF9800),
                        ),
                      ),
                    ],
                  ),
                  // Title
                  const Text(
                    '한국어',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // Hearts
                  Row(
                    children: [
                      Icon(Icons.favorite,
                          color: widget.progress.hearts > 0
                              ? AppTheme.primaryRed
                              : Colors.grey,
                          size: 28),
                      const SizedBox(width: 4),
                      Text(
                        '${widget.progress.hearts}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: widget.progress.hearts > 0
                              ? AppTheme.primaryRed
                              : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // XP bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${widget.progress.levelName} daraja',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                      Text(
                        '${widget.progress.totalXP} / ${widget.progress.nextLevelXP} XP',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: widget.progress.level < 3
                          ? widget.progress.totalXP / widget.progress.nextLevelXP
                          : 1.0,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                          AppTheme.primaryBlue),
                      minHeight: 10,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Lesson Path
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: List.generate(_lessons.length, (index) {
                          final lesson = _lessons[index];
                          final isCompleted =
                              widget.progress.completedLessons.contains(lesson.id);
                          final isUnlocked = index == 0 ||
                              widget.progress.completedLessons
                                  .contains(_lessons[index - 1].id);
                          final isCurrent = isUnlocked && !isCompleted;

                          // Zigzag offset
                          final offset = (index % 3 == 0)
                              ? 0.0
                              : (index % 3 == 1)
                                  ? 60.0
                                  : -60.0;

                          return Column(
                            children: [
                              if (index > 0)
                                SizedBox(
                                  height: 30,
                                  child: CustomPaint(
                                    size: const Size(double.infinity, 30),
                                    painter: _PathLinePainter(
                                      isCompleted: widget.progress.completedLessons
                                          .contains(_lessons[index - 1].id),
                                    ),
                                  ),
                                ),
                              Transform.translate(
                                offset: Offset(offset, 0),
                                child: _buildLessonNode(
                                  context,
                                  lesson: lesson,
                                  isCompleted: isCompleted,
                                  isCurrent: isCurrent,
                                  isUnlocked: isUnlocked,
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSignUpDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Column(
          children: [
            Icon(Icons.lock_outline, color: AppTheme.primaryBlue, size: 48),
            SizedBox(height: 8),
            Text(
              'Ro\'yxatdan o\'ting',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
        content: const Text(
          'Davom etish uchun hisobingizga kiring yoki ro\'yxatdan o\'ting. Bu orqali progressingiz saqlanadi.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Keyinroq'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(ctx).pop();
              Navigator.of(context).pushReplacementNamed('/login');
            },
            icon: const Icon(Icons.login, size: 20),
            label: const Text('Kirish'),
          ),
        ],
      ),
    );
  }

  Future<void> _showSubscriptionGate() async {
    await SettingsService.loadChannelUrls();
    final telegramUrl = SettingsService.telegramUrl;
    final youtubeUrl = SettingsService.youtubeUrl;

    if (telegramUrl.isEmpty && youtubeUrl.isEmpty) {
      // Admin hali havolalarni qo'ymagan — o'tkazib yuborish
      widget.progress.channelsSubscribed = true;
      await ProgressService.saveProgress(widget.progress);
      return;
    }

    if (!mounted) return;

    bool telegramClicked = false;
    bool youtubeClicked = false;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            final bothDone = (telegramUrl.isEmpty || telegramClicked) &&
                (youtubeUrl.isEmpty || youtubeClicked);

            return AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              title: const Row(
                children: [
                  Icon(Icons.lock_open, color: AppTheme.primaryBlue, size: 28),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Darslarni ochish',
                      style: TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Kanallarimizga obuna bo\'lib, yangiliklar va qo\'shimcha darslardan xabardor bo\'ling:',
                    style: TextStyle(fontSize: 15, color: Colors.black87),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  if (telegramUrl.isNotEmpty)
                    _subscribeButton(
                      icon: Icons.send,
                      label: 'Telegram kanal',
                      color: const Color(0xFF0088CC),
                      done: telegramClicked,
                      onTap: () async {
                        try {
                          final uri = Uri.parse(telegramUrl);
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri,
                                mode: LaunchMode.externalApplication);
                          }
                        } catch (_) {}
                        setDialogState(() => telegramClicked = true);
                      },
                    ),
                  if (telegramUrl.isNotEmpty && youtubeUrl.isNotEmpty)
                    const SizedBox(height: 12),
                  if (youtubeUrl.isNotEmpty)
                    _subscribeButton(
                      icon: Icons.play_circle_fill,
                      label: 'YouTube kanal',
                      color: const Color(0xFFFF0000),
                      done: youtubeClicked,
                      onTap: () async {
                        try {
                          final uri = Uri.parse(youtubeUrl);
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri,
                                mode: LaunchMode.externalApplication);
                          }
                        } catch (_) {}
                        setDialogState(() => youtubeClicked = true);
                      },
                    ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: bothDone
                          ? () async {
                              widget.progress.channelsSubscribed = true;
                              await ProgressService.saveProgress(
                                  widget.progress);
                              if (ctx.mounted) Navigator.pop(ctx);
                            }
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryBlue,
                        disabledBackgroundColor: Colors.grey.shade300,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(
                        bothDone ? 'Davom etish' : 'Obuna bo\'ling va davom eting',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: bothDone ? Colors.white : Colors.grey.shade500,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: TextButton(
                      onPressed: () async {
                        widget.progress.channelsSubscribed = true;
                        await ProgressService.saveProgress(widget.progress);
                        if (ctx.mounted) Navigator.pop(ctx);
                      },
                      child: Text(
                        'O\'tkazib yuborish',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _subscribeButton({
    required IconData icon,
    required String label,
    required Color color,
    required bool done,
    required VoidCallback onTap,
  }) {
    return Material(
      color: done ? Colors.green.shade50 : color.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: done ? null : onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(done ? Icons.check_circle : icon,
                  color: done ? Colors.green : color, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: done ? Colors.green : Colors.black87,
                  ),
                ),
              ),
              if (!done)
                Icon(Icons.open_in_new, color: color, size: 20),
              if (done)
                const Text('Obuna bo\'ldingiz',
                    style: TextStyle(color: Colors.green, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLessonNode(
    BuildContext context, {
    required Lesson lesson,
    required bool isCompleted,
    required bool isCurrent,
    required bool isUnlocked,
  }) {
    Color bgColor;
    Color iconColor;
    Color borderColor;

    if (isCompleted) {
      bgColor = const Color(0xFF4CAF50);
      iconColor = Colors.white;
      borderColor = const Color(0xFF388E3C);
    } else if (isCurrent) {
      bgColor = AppTheme.primaryBlue;
      iconColor = Colors.white;
      borderColor = const Color(0xFF003080);
    } else {
      bgColor = Colors.grey.shade300;
      iconColor = Colors.grey.shade500;
      borderColor = Colors.grey.shade400;
    }

    return GestureDetector(
      onTap: isUnlocked
          ? () async {
              if (widget.progress.hearts <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        'Yuraklaringiz tugadi! Ertaga qayta urinib ko\'ring.'),
                    backgroundColor: AppTheme.primaryRed,
                  ),
                );
                return;
              }

              // Guest uchun 2-darsdan boshlab sign up talab qilish
              if (!AuthService.isLoggedIn && lesson.id > 1) {
                if (!context.mounted) return;
                _showSignUpDialog();
                return;
              }

              // 3-darsdan keyin obuna gate
              if (lesson.id > 3 && !widget.progress.channelsSubscribed) {
                await _showSubscriptionGate();
                if (!widget.progress.channelsSubscribed) return;
              }

              if (!context.mounted) return;
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => LessonPlayScreen(
                    lesson: lesson,
                    progress: widget.progress,
                  ),
                ),
              );
              widget.onProgressChanged();
            }
          : null,
      child: Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: bgColor,
              border: Border.all(color: borderColor, width: 3),
              boxShadow: isCurrent
                  ? [
                      BoxShadow(
                        color: AppTheme.primaryBlue.withValues(alpha: 0.4),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: isCompleted
                  ? const Icon(Icons.check, color: Colors.white, size: 32)
                  : isUnlocked
                      ? Icon(lesson.icon, color: iconColor, size: 28)
                      : Icon(Icons.lock, color: iconColor, size: 24),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            lesson.title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: isUnlocked ? AppTheme.darkText : Colors.grey,
            ),
          ),
          Text(
            lesson.subtitle,
            style: TextStyle(
              fontSize: 11,
              color: isUnlocked ? Colors.grey.shade600 : Colors.grey.shade400,
            ),
            textAlign: TextAlign.center,
          ),
          // Mashq natijasi
          if (isCompleted &&
              widget.progress.lessonScores
                  .containsKey('${lesson.id}'))
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                widget.progress.lessonScores['${lesson.id}'] ?? '',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
            ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _PathLinePainter extends CustomPainter {
  final bool isCompleted;

  _PathLinePainter({required this.isCompleted});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isCompleted ? const Color(0xFF4CAF50) : Colors.grey.shade300
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final dashWidth = 6.0;
    final dashSpace = 4.0;
    final centerX = size.width / 2;

    double startY = 0;
    while (startY < size.height) {
      canvas.drawLine(
        Offset(centerX, startY),
        Offset(centerX, (startY + dashWidth).clamp(0, size.height)),
        paint,
      );
      startY += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
