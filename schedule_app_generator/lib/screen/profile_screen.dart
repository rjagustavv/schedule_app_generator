import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/schedule_provider.dart';
import '../auth/login_screen.dart';

// 1. UPDATE PALET WARNA (Menambahkan varian Dark Mode)
class ModernTheme {
  // Warna Utama (Tetap sama di kedua mode)
  static const Color primaryBlue = Color(0xFF2563EB); // Royal Blue
  static const Color errorRed = Color(0xFFEF4444);

  // Palet Light Mode
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Colors.white;
  static const Color lightTextPrimary = Color(0xFF1E293B);
  static const Color lightTextSecondary = Color(0xFF64748B);
  static const Color lightAccent = Color(0xFFEFF6FF); // Biru muda banget

  // Palet Dark Mode
  static const Color darkBackground = Color(
    0xFF0F172A,
  ); // Slate 900 (Gelap banget)
  static const Color darkSurface = Color(
    0xFF1E293B,
  ); // Slate 800 (Agak terang dikit)
  static const Color darkTextPrimary = Color(0xFFF8FAFC); // Putih tulang
  static const Color darkTextSecondary = Color(0xFF94A3B8); // Abu-abu terang
  static const Color darkAccent = Color(0xFF1E3A8A); // Biru tua
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    final scheduleProvider = Provider.of<ScheduleProvider>(
      context,
      listen: false,
    );
    final isDark = scheduleProvider.themeMode == ThemeMode.dark;

    // Warna teks untuk dialog
    final textColor = isDark
        ? ModernTheme.darkTextPrimary
        : ModernTheme.lightTextPrimary;
    final subTextColor = isDark
        ? ModernTheme.darkTextSecondary
        : ModernTheme.lightTextSecondary;
    final dialogBg = isDark
        ? ModernTheme.darkSurface
        : ModernTheme.lightSurface;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: dialogBg,
        title: Text('Sign Out', style: TextStyle(color: textColor)),
        content: Text(
          'Are you sure you want to log out?',
          style: TextStyle(color: subTextColor),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel', style: TextStyle(color: subTextColor)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Log Out',
              style: TextStyle(
                color: ModernTheme.errorRed,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await FirebaseAuth.instance.signOut();
      if (context.mounted) {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const LoginScreen()),
          (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final scheduleProvider = Provider.of<ScheduleProvider>(context);

    // 2. CEK APAKAH DARK MODE AKTIF
    final isDark = scheduleProvider.themeMode == ThemeMode.dark;

    // 3. TENTUKAN WARNA BERDASARKAN MODE
    final bgColor = isDark
        ? ModernTheme.darkBackground
        : ModernTheme.lightBackground;
    final surfaceColor = isDark
        ? ModernTheme.darkSurface
        : ModernTheme.lightSurface;
    final textPrimary = isDark
        ? ModernTheme.darkTextPrimary
        : ModernTheme.lightTextPrimary;
    final textSecondary = isDark
        ? ModernTheme.darkTextSecondary
        : ModernTheme.lightTextSecondary;
    final accentColor = isDark
        ? ModernTheme.darkAccent
        : ModernTheme.lightAccent;

    final displayName = user?.displayName?.isNotEmpty == true
        ? user!.displayName!
        : user?.email?.split('@').first ?? 'User';
    final email = user?.email ?? 'No email';
    final initial = displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U';

    return Scaffold(
      backgroundColor: bgColor, // Pakai variabel dinamis
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            size: 20,
            color: textPrimary,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'My Profile',
          style: TextStyle(
            color: textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // ─── 1. BIG PROFILE HEADER ──────────────────────────────
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: ModernTheme.primaryBlue,
                      boxShadow: [
                        BoxShadow(
                          color: ModernTheme.primaryBlue.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                      border: Border.all(color: surfaceColor, width: 4),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      initial,
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    displayName,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    email,
                    style: TextStyle(fontSize: 14, color: textSecondary),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: accentColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Free Account',
                      style: TextStyle(
                        color: ModernTheme.primaryBlue,
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // ─── 2. SETTINGS MENU ──────────────────────────────────
            _buildSectionHeader('APP SETTINGS', textSecondary),

            Container(
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(
                      isDark ? 0.2 : 0.03,
                    ), // Shadow lebih gelap di dark mode
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildMenuTile(
                    icon: isDark
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded,
                    title: 'Dark Mode',
                    subtitle: isDark ? 'On' : 'Off',
                    trailing: Switch.adaptive(
                      value: isDark,
                      activeColor: ModernTheme.primaryBlue,
                      onChanged: (val) => scheduleProvider.toggleTheme(val),
                    ),
                    accentColor: accentColor,
                    textColor: textPrimary,
                    subTextColor: textSecondary,
                  ),
                  _buildDivider(isDark),
                  _buildMenuTile(
                    icon: Icons.notifications_none_rounded,
                    title: 'Notifications',
                    subtitle: 'Manage alerts',
                    onTap: () {},
                    accentColor: accentColor,
                    textColor: textPrimary,
                    subTextColor: textSecondary,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _buildSectionHeader('ACCOUNT', textSecondary),

            Container(
              decoration: BoxDecoration(
                color: surfaceColor,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.2 : 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildMenuTile(
                    icon: Icons.person_outline_rounded,
                    title: 'Edit Profile',
                    onTap: () {},
                    accentColor: accentColor,
                    textColor: textPrimary,
                    subTextColor: textSecondary,
                  ),
                  _buildDivider(isDark),
                  _buildMenuTile(
                    icon: Icons.lock_outline_rounded,
                    title: 'Change Password',
                    onTap: () {},
                    accentColor: accentColor,
                    textColor: textPrimary,
                    subTextColor: textSecondary,
                  ),
                  _buildDivider(isDark),
                  _buildMenuTile(
                    icon: Icons.info_outline_rounded,
                    title: 'About App',
                    subtitle: 'Version 1.0.0',
                    onTap: () {},
                    accentColor: accentColor,
                    textColor: textPrimary,
                    subTextColor: textSecondary,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // ─── 3. LOGOUT BUTTON ──────────────────────────────────
            SizedBox(
              width: double.infinity,
              height: 56,
              child: TextButton(
                onPressed: () => _logout(context),
                style: TextButton.styleFrom(
                  backgroundColor: ModernTheme.errorRed.withOpacity(0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.logout_rounded,
                      color: ModernTheme.errorRed,
                      size: 22,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Log Out',
                      style: TextStyle(
                        color: ModernTheme.errorRed,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Made with Raja Gustav by Flutter',
              style: TextStyle(color: textSecondary, fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color textColor) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: textColor,
            letterSpacing: 1.0,
          ),
        ),
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required Color accentColor,
    required Color textColor,
    required Color subTextColor,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: accentColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: ModernTheme.primaryBlue, size: 22),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: textColor,
          fontSize: 15,
        ),
      ),
      subtitle: subtitle != null
          ? Text(subtitle, style: TextStyle(color: subTextColor, fontSize: 13))
          : null,
      trailing:
          trailing ??
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: subTextColor.withOpacity(0.5),
          ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Divider(
      height: 1,
      thickness: 1,
      color: isDark ? Colors.white10 : Colors.grey.withOpacity(0.1),
      indent: 70,
      endIndent: 20,
    );
  }
}
