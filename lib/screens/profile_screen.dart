import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/user_progress.dart';
import '../data/lessons_data.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/progress_service.dart';
import 'about_screen.dart';

class ProfileScreen extends StatefulWidget {
  final UserProgress progress;
  final VoidCallback? onSignOut;

  const ProfileScreen({super.key, required this.progress, this.onSignOut});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late UserProgress progress;

  @override
  void initState() {
    super.initState();
    progress = widget.progress;
  }

  @override
  void didUpdateWidget(covariant ProfileScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    progress = widget.progress;
  }

  void _showSetNicknameDialog() {
    final controller = TextEditingController();
    String? errorText;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('Nik qo\'ying'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Diqqat: Nikni faqat bir marta qo\'yish mumkin!',
                style: TextStyle(fontSize: 13, color: Colors.orange),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                maxLength: 20,
                decoration: InputDecoration(
                  hintText: 'Nikingizni kiriting',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  errorText: errorText,
                  prefixIcon: const Icon(Icons.alternate_email),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Bekor qilish'),
            ),
            ElevatedButton(
              onPressed: () async {
                final nick = controller.text.trim();
                if (nick.isEmpty || nick.length < 3) {
                  setDialogState(() => errorText = 'Kamida 3 ta belgi kiriting');
                  return;
                }
                if (!RegExp(r'^[a-zA-Z0-9_]+$').hasMatch(nick)) {
                  setDialogState(() => errorText = 'Faqat harf, raqam va _ ishlatish mumkin');
                  return;
                }

                // Uniqueness tekshirish
                final available = await FirestoreService.isNicknameAvailable(nick);
                if (!available) {
                  setDialogState(() => errorText = 'Bu nik allaqachon band!');
                  return;
                }

                final success = await FirestoreService.setNickname(progress.uid, nick);
                if (success) {
                  progress.nickname = nick;
                  progress.nicknameSet = true;
                  await ProgressService.saveProgress(progress);
                  if (mounted) {
                    Navigator.of(ctx).pop();
                    setState(() {});
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Nik muvaffaqiyatli qo\'yildi!'),
                        backgroundColor: Color(0xFF4CAF50),
                      ),
                    );
                  }
                }
              },
              child: const Text('Saqlash'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalLessons = LessonsData.lessons.length;
    final completedCount = progress.completedLessons.length;
    final isLoggedIn = AuthService.isLoggedIn;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        automaticallyImplyLeading: false,
        actions: [
          if (isLoggedIn)
            IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () => _showSignOutDialog(context),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Avatar & Level
            _buildAvatar(),
            const SizedBox(height: 8),

            // Nickname yoki ism
            if (progress.nickname.isNotEmpty)
              Text(
                '@${progress.nickname}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryBlue,
                ),
              ),
            if (progress.displayName.isNotEmpty)
              Text(
                progress.displayName,
                style: TextStyle(
                  fontSize: progress.nickname.isNotEmpty ? 15 : 20,
                  fontWeight: progress.nickname.isNotEmpty ? FontWeight.w500 : FontWeight.bold,
                  color: progress.nickname.isNotEmpty ? Colors.grey.shade600 : AppTheme.darkText,
                ),
              ),
            if (progress.email.isNotEmpty)
              Text(
                progress.email,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade500,
                ),
              ),

            // Nik qo'yish tugmasi
            if (isLoggedIn && !progress.nicknameSet) ...[
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _showSetNicknameDialog,
                icon: const Icon(Icons.alternate_email, size: 18),
                label: const Text('Nik qo\'yish'),
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  side: const BorderSide(color: AppTheme.primaryBlue),
                ),
              ),
            ],

            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: _getLevelColor(progress.level).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _getLevelColor(progress.level).withValues(alpha: 0.3),
                ),
              ),
              child: Text(
                progress.levelName,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: _getLevelColor(progress.level),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Stats Grid
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    icon: Icons.star,
                    iconColor: const Color(0xFFFFB300),
                    label: 'Jami XP',
                    value: '${progress.totalXP}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    icon: Icons.local_fire_department,
                    iconColor: const Color(0xFFFF9800),
                    label: 'Streak',
                    value: '${progress.streak} kun',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    icon: Icons.favorite,
                    iconColor: AppTheme.primaryRed,
                    label: 'Yuraklar',
                    value: '${progress.hearts} / 5',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    icon: Icons.check_circle,
                    iconColor: const Color(0xFF4CAF50),
                    label: 'Darslar',
                    value: '$completedCount / $totalLessons',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Progress section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Umumiy progress',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  _buildProgressRow(
                    context,
                    label: 'Keyingi daraja',
                    current: progress.totalXP,
                    total: progress.nextLevelXP,
                    color: AppTheme.primaryBlue,
                  ),
                  const SizedBox(height: 16),
                  _buildProgressRow(
                    context,
                    label: 'Darslar',
                    current: completedCount,
                    total: totalLessons,
                    color: const Color(0xFF4CAF50),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Achievements
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Yutuqlar',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  _buildAchievement(
                    icon: Icons.school,
                    title: 'Birinchi dars',
                    description: 'Birinchi darsni tugatish',
                    unlocked: completedCount >= 1,
                  ),
                  _buildAchievement(
                    icon: Icons.local_fire_department,
                    title: '3 kunlik streak',
                    description: '3 kun ketma-ket o\'qish',
                    unlocked: progress.streak >= 3,
                  ),
                  _buildAchievement(
                    icon: Icons.star,
                    title: '500 XP',
                    description: '500 XP to\'plash',
                    unlocked: progress.totalXP >= 500,
                  ),
                  _buildAchievement(
                    icon: Icons.emoji_events,
                    title: 'Barcha darslar',
                    description: 'Barcha darslarni tugatish',
                    unlocked: completedCount >= totalLessons,
                  ),
                ],
              ),
            ),

            // Ilova haqida
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutScreen()),
                  );
                },
                icon: const Icon(Icons.info_outline, size: 20),
                label: const Text('Ilova haqida'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  side: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),

            // Hisobni o'chirish
            if (isLoggedIn) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _showDeleteAccountDialog(context),
                  icon: const Icon(Icons.delete_forever, size: 20, color: AppTheme.primaryRed),
                  label: const Text(
                    'Hisobni o\'chirish',
                    style: TextStyle(color: AppTheme.primaryRed),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    side: const BorderSide(color: AppTheme.primaryRed),
                  ),
                ),
              ),
            ],

            // Sign in prompt for anonymous users
            if (!isLoggedIn) ...[
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  children: [
                    const Icon(Icons.cloud_off,
                        size: 40, color: AppTheme.primaryBlue),
                    const SizedBox(height: 12),
                    const Text(
                      'Progressingiz faqat shu qurilmada saqlanmoqda',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: AppTheme.darkText),
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pushReplacementNamed('/login');
                      },
                      icon: const Icon(Icons.login, size: 20),
                      label: const Text('Kirish'),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar() {
    if (progress.photoUrl.isNotEmpty) {
      return CircleAvatar(
        radius: 50,
        backgroundImage: NetworkImage(progress.photoUrl),
        backgroundColor: AppTheme.primaryBlue.withValues(alpha: 0.1),
        onBackgroundImageError: (_, __) {},
      );
    }
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppTheme.primaryBlue.withValues(alpha: 0.1),
        border: Border.all(color: AppTheme.primaryBlue, width: 3),
      ),
      child: const Center(
        child: Text(
          '\ud55c',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryBlue,
          ),
        ),
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: AppTheme.primaryRed, size: 28),
            SizedBox(width: 8),
            Text('Hisobni o\'chirish'),
          ],
        ),
        content: const Text(
          'Hisobingiz va barcha ma\'lumotlaringiz (XP, progress, nik) butunlay o\'chiriladi. Bu amalni qaytarib bo\'lmaydi!',
          style: TextStyle(fontSize: 15, height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              final success = await AuthService.deleteAccount();
              if (mounted) {
                if (success) {
                  Navigator.of(context).pushReplacementNamed('/login');
                } else {
                  // Re-auth kerak bo'lsa qayta login qilish
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Hisobni o\'chirish uchun qayta kiring va urinib ko\'ring.'),
                      backgroundColor: AppTheme.primaryRed,
                    ),
                  );
                }
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryRed,
            ),
            child: const Text('O\'chirish'),
          ),
        ],
      ),
    );
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Chiqish'),
        content: const Text('Hisobingizdan chiqmoqchimisiz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Bekor qilish'),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await AuthService.signOut();
              widget.onSignOut?.call();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryRed,
            ),
            child: const Text('Chiqish'),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 32),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressRow(
    BuildContext context, {
    required String label,
    required int current,
    required int total,
    required Color color,
  }) {
    final prog = total > 0 ? (current / total).clamp(0.0, 1.0) : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 14)),
            Text(
              '$current / $total',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: prog,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(color),
            minHeight: 8,
          ),
        ),
      ],
    );
  }

  Widget _buildAchievement({
    required IconData icon,
    required String title,
    required String description,
    required bool unlocked,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: unlocked
                  ? const Color(0xFFFFB300).withValues(alpha: 0.15)
                  : Colors.grey.shade200,
            ),
            child: Icon(
              icon,
              color: unlocked ? const Color(0xFFFFB300) : Colors.grey,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: unlocked ? AppTheme.darkText : Colors.grey,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          if (unlocked)
            const Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 24)
          else
            Icon(Icons.lock, color: Colors.grey.shade400, size: 20),
        ],
      ),
    );
  }

  Color _getLevelColor(int level) {
    switch (level) {
      case 4:
      case 5:
        return const Color(0xFFFFB300);
      case 3:
        return AppTheme.primaryBlue;
      default:
        return const Color(0xFF4CAF50);
    }
  }
}
