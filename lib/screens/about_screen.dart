import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ilova haqida'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // App icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/icon.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // App name
            const Text(
              'Koreys Tili',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryBlue,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'v1.0.0',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade500,
              ),
            ),

            const SizedBox(height: 8),
            Text(
              "O'zbek tilida koreys tilini o'rganing",
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade600,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 32),

            // Developer info card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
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
                  // Company logo
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFF001840),
                          Color(0xFF0047A0),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.primaryBlue.withValues(alpha: 0.3),
                          blurRadius: 12,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text(
                        'Z',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'ZeroUp',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.darkText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Software Development',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade500,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 16),

                  _buildInfoRow(
                    icon: Icons.person,
                    label: 'Dasturchi',
                    value: 'Nabiyev Abubakir',
                  ),
                  const SizedBox(height: 14),
                  _buildInfoRow(
                    icon: Icons.business,
                    label: 'Kompaniya',
                    value: 'ZeroUp',
                  ),
                  const SizedBox(height: 14),
                  _buildInfoRow(
                    icon: Icons.category,
                    label: 'Kategoriya',
                    value: "Ta'lim",
                  ),
                  const SizedBox(height: 14),
                  _buildInfoRow(
                    icon: Icons.language,
                    label: 'Tillar',
                    value: "O'zbek, Koreys",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Features card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ilova imkoniyatlari',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.darkText,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildFeatureItem(
                    icon: Icons.menu_book,
                    text: 'Interaktiv darslar',
                  ),
                  _buildFeatureItem(
                    icon: Icons.volume_up,
                    text: 'Koreys talaffuzi (TTS)',
                  ),
                  _buildFeatureItem(
                    icon: Icons.quiz,
                    text: 'Mashqlar va testlar',
                  ),
                  _buildFeatureItem(
                    icon: Icons.translate,
                    text: "Alifbo va so'z boyligi",
                  ),
                  _buildFeatureItem(
                    icon: Icons.emoji_events,
                    text: 'Reyting tizimi',
                  ),
                  _buildFeatureItem(
                    icon: Icons.local_fire_department,
                    text: 'Kunlik streak',
                  ),
                ],
              ),
            ),

            // Maxfiylik siyosati
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      title: const Text('Maxfiylik siyosati'),
                      content: const SingleChildScrollView(
                        child: Text(
                          'Koreys Tili ilovasi (ZeroUp tomonidan ishlab chiqilgan) '
                          'foydalanuvchilarning shaxsiy ma\'lumotlarini himoya qilishga '
                          'sodiqdir.\n\n'
                          'To\'planadigan ma\'lumotlar:\n'
                          '• Google hisobingiz orqali kirganingizda: ismingiz, email '
                          'manzilingiz va profil rasmingiz.\n'
                          '• Ilova ichidagi progressingiz: XP, streak, yuraklar, '
                          'tugatilgan darslar va mashq natijalari.\n'
                          '• Nik (ixtiyoriy) — reyting jadvalida ko\'rsatiladi.\n\n'
                          'Ma\'lumotlardan foydalanish:\n'
                          '• Ma\'lumotlaringiz faqat ilova funksiyalarini ta\'minlash '
                          'uchun ishlatiladi.\n'
                          '• Uchinchi tomonlarga hech qanday ma\'lumot berilmaydi.\n'
                          '• Ma\'lumotlar Firebase serverlarida xavfsiz saqlanadi.\n\n'
                          'Foydalanuvchi huquqlari:\n'
                          '• Istalgan vaqtda hisobingizni o\'chirishingiz mumkin '
                          '(Profil > Hisobni o\'chirish).\n'
                          '• Hisobni o\'chirganingizda barcha ma\'lumotlaringiz '
                          'serverdan butunlay o\'chiriladi.\n\n'
                          'Aloqa:\n'
                          'Savollar bo\'lsa: zeroUp.dev@gmail.com',
                          style: TextStyle(fontSize: 14, height: 1.6),
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: const Text('Yopish'),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.privacy_tip_outlined, size: 20),
                label: const Text('Maxfiylik siyosati'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  side: BorderSide(color: Colors.grey.shade300),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Copyright
            Text(
              '© 2025 ZeroUp. Barcha huquqlar himoyalangan.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade400,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  static Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppTheme.primaryBlue.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppTheme.primaryBlue, size: 20),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade500,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppTheme.darkText,
              ),
            ),
          ],
        ),
      ],
    );
  }

  static Widget _buildFeatureItem({
    required IconData icon,
    required String text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryBlue, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15, color: AppTheme.darkText),
            ),
          ),
        ],
      ),
    );
  }
}
