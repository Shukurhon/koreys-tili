import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../models/user_progress.dart';
import '../services/auth_service.dart';
import '../services/progress_service.dart';
import '../services/notification_service.dart';
import 'lesson_path_screen.dart';
import 'vocabulary/vocabulary_screen.dart';
import 'leaderboard_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  UserProgress? _progress;

  @override
  void initState() {
    super.initState();
    _loadProgress();
    _setupNotifications();
  }

  Future<void> _loadProgress() async {
    try {
      final progress = await ProgressService.loadProgress();
      if (mounted) {
        setState(() {
          _progress = progress;
        });
      }
    } catch (_) {}
  }

  void _setupNotifications() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      NotificationService.setupForegroundHandler(context);
      NotificationService.setupBackgroundHandler();
      NotificationService.checkFirestoreNotifications(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_progress == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final screens = [
      LessonPathScreen(
        progress: _progress!,
        onProgressChanged: () => _loadProgress(),
      ),
      const VocabularyScreen(),
      const LeaderboardScreen(),
      ProfileScreen(
        progress: _progress!,
        onSignOut: () => _onSignOut(),
      ),
    ];

    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            // Guest uchun Lug'at va Reyting cheklangan
            if (!AuthService.isLoggedIn && (index == 1 || index == 2)) {
              _showSignUpDialog();
              return;
            }
            setState(() => _currentIndex = index);
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppTheme.primaryBlue,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.route),
              label: 'Darslar',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book),
              label: 'Lug\'at',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.emoji_events),
              label: 'Reyting',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profil',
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
          'Bu funksiyadan foydalanish uchun hisobingizga kiring yoki ro\'yxatdan o\'ting.',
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

  void _onSignOut() {
    Navigator.of(context).pushReplacementNamed('/login');
  }
}
