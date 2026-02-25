import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/schedule_provider.dart';
import 'add_task_screen.dart';
import 'profile_screen.dart';
import 'result_screen.dart';

// ─── 1. DEFINISI TEMA (Samakan dengan ProfileScreen) ──────────────────
class ModernTheme {
  // Warna Utama
  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color errorRed = Color(0xFFEF4444);

  // Palet Light
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Colors.white;
  static const Color lightTextPrimary = Color(0xFF1E293B);
  static const Color lightTextSecondary = Color(0xFF64748B);

  // Palet Dark
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkTextPrimary = Color(0xFFF8FAFC);
  static const Color darkTextSecondary = Color(0xFF94A3B8);
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const ProfileScreen()),
      );
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. Ambil Status Dark Mode
    final scheduleProvider = Provider.of<ScheduleProvider>(context);
    final isDark = scheduleProvider.themeMode == ThemeMode.dark;

    // 2. Tentukan Warna Dasar Halaman
    final bgColor = isDark
        ? ModernTheme.darkBackground
        : ModernTheme.lightBackground;
    final navColor = isDark
        ? ModernTheme.darkSurface
        : ModernTheme.lightSurface;
    final unselectedItemColor = isDark
        ? ModernTheme.darkTextSecondary
        : ModernTheme.lightTextSecondary;

    return Scaffold(
      backgroundColor: bgColor, // Background dinamis
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar (Kirim status isDark)
            _buildCustomHeader(isDark),

            // Content Body
            Expanded(
              child: _selectedIndex == 0
                  ? TaskListTab(isDark: isDark)
                  : HistoryTab(isDark: isDark),
            ),
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddTaskScreen(),
                  ),
                );
              },
              backgroundColor: ModernTheme.primaryBlue,
              elevation: 4,
              shape: const CircleBorder(),
              child: const Icon(Icons.add, color: Colors.white, size: 28),
            )
          : null,

      // Bottom Navigation Bar
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: navColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(isDark ? 0.3 : 0.05),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: navColor, // Navbar dinamis
          elevation: 0,
          selectedItemColor: ModernTheme.primaryBlue,
          unselectedItemColor: unselectedItemColor.withOpacity(0.6),
          selectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
          unselectedLabelStyle: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_rounded),
              activeIcon: Icon(Icons.calendar_month_rounded),
              label: 'Tasks',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history_rounded),
              activeIcon: Icon(Icons.manage_history_rounded),
              label: 'History',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomHeader(bool isDark) {
    // Tentukan warna teks header
    final titleColor = isDark
        ? ModernTheme.darkTextPrimary
        : ModernTheme.lightTextPrimary;
    final dateColor = isDark
        ? ModernTheme.darkTextSecondary
        : ModernTheme.lightTextSecondary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      color: Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('EEEE, d MMMM').format(DateTime.now()),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: dateColor,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _selectedIndex == 0 ? 'My Schedule' : 'History',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  color: titleColor,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          // Avatar
          GestureDetector(
            onTap: () => _onItemTapped(2),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: ModernTheme.primaryBlue.withOpacity(0.5),
                  width: 2,
                ),
              ),
              child: const CircleAvatar(
                radius: 20,
                backgroundColor: ModernTheme.primaryBlue,
                child: Icon(Icons.person, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// TASK LIST TAB (DARK MODE READY)
// ─────────────────────────────────────────────

class TaskListTab extends StatelessWidget {
  final bool isDark; // Terima status tema
  const TaskListTab({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final scheduleProvider = Provider.of<ScheduleProvider>(context);
    final tasks = scheduleProvider.tasks;

    if (tasks.isEmpty) {
      return _buildEmptyState();
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      itemCount: tasks.length + 1,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        if (index == tasks.length) {
          return Column(
            children: [
              const SizedBox(height: 24),
              _buildGenerateButton(context, scheduleProvider),
              const SizedBox(height: 100),
            ],
          );
        }

        final task = tasks[index];
        return _ModernTaskCard(
          title: task.title,
          dateTime: task.dateTime,
          isDark: isDark, // Teruskan status tema ke kartu
          onDismiss: () {
            scheduleProvider.deleteTask(task.id);
            _showSnackBar(context, 'Task completed & removed');
          },
          dismissKey: Key(task.id),
        );
      },
    );
  }

  Widget _buildGenerateButton(
    BuildContext context,
    ScheduleProvider scheduleProvider,
  ) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        onPressed: scheduleProvider.isLoading
            ? null
            : () async {
                await scheduleProvider.generateScheduleInsights();
                if (context.mounted &&
                    scheduleProvider.generatedContent != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultScreen(
                        content: scheduleProvider.generatedContent!,
                      ),
                    ),
                  );
                }
              },
        style: ElevatedButton.styleFrom(
          backgroundColor: ModernTheme.primaryBlue,
          foregroundColor: Colors.white,
          elevation: 4,
          shadowColor: ModernTheme.primaryBlue.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: scheduleProvider.isLoading
            ? const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2.5,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.auto_awesome_rounded, size: 22),
                  SizedBox(width: 12),
                  Text(
                    'Generate AI Insights',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final textColor = isDark
        ? ModernTheme.darkTextPrimary
        : ModernTheme.lightTextPrimary;
    final subTextColor = isDark
        ? ModernTheme.darkTextSecondary
        : ModernTheme.lightTextSecondary;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: isDark ? ModernTheme.darkSurface : const Color(0xFFEFF6FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.assignment_add,
              size: 48,
              color: ModernTheme.primaryBlue,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'No tasks yet',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the + button to start planning',
            style: TextStyle(color: subTextColor, fontSize: 14),
          ),
        ],
      ),
    );
  }

  void _showSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1E293B), // Tetap gelap untuk snackbar
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(20),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// HISTORY TAB (DARK MODE READY)
// ─────────────────────────────────────────────

class HistoryTab extends StatelessWidget {
  final bool isDark;
  const HistoryTab({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final scheduleProvider = Provider.of<ScheduleProvider>(context);
    final history = scheduleProvider.history;

    // Warna Teks
    final textColor = isDark
        ? ModernTheme.darkTextPrimary
        : ModernTheme.lightTextPrimary;
    final subTextColor = isDark
        ? ModernTheme.darkTextSecondary
        : ModernTheme.lightTextSecondary;
    final surfaceColor = isDark
        ? ModernTheme.darkSurface
        : ModernTheme.lightSurface;

    if (history.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.history_toggle_off_rounded,
              size: 60,
              color: subTextColor.withOpacity(0.3),
            ),
            const SizedBox(height: 16),
            Text(
              'No history available',
              style: TextStyle(
                color: subTextColor,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      itemCount: history.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = history[index];
        final preview = item.content.replaceAll('\n', ' ');

        return Dismissible(
          key: Key(item.id),
          direction: DismissDirection.endToStart,
          onDismissed: (_) {
            scheduleProvider.deleteHistory(item.id);
          },
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            decoration: BoxDecoration(
              color: ModernTheme.errorRed.withOpacity(0.2),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.delete_outline,
              color: ModernTheme.errorRed,
            ),
          ),
          child: GestureDetector(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ResultScreen(content: item.content),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: surfaceColor, // Kartu dinamis
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.2 : 0.03),
                    offset: const Offset(0, 4),
                    blurRadius: 12,
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: isDark
                          ? const Color(0xFF1E3A8A)
                          : const Color(0xFFEFF6FF),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.analytics_outlined,
                      color: ModernTheme.primaryBlue,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateFormat(
                            'MMM d, yyyy · HH:mm',
                          ).format(item.timestamp),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: ModernTheme.primaryBlue,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          preview,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: subTextColor,
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 14,
                    color: subTextColor,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// MODERN TASK CARD WIDGET (DARK MODE READY)
// ─────────────────────────────────────────────

class _ModernTaskCard extends StatelessWidget {
  final String title;
  final DateTime dateTime;
  final VoidCallback onDismiss;
  final Key dismissKey;
  final bool isDark; // Tambahan parameter

  const _ModernTaskCard({
    required this.title,
    required this.dateTime,
    required this.onDismiss,
    required this.dismissKey,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final isToday = DateUtils.isSameDay(dateTime, DateTime.now());

    // Tentukan warna berdasarkan tema
    final surfaceColor = isDark
        ? ModernTheme.darkSurface
        : ModernTheme.lightSurface;
    final titleColor = isDark
        ? ModernTheme.darkTextPrimary
        : ModernTheme.lightTextPrimary;
    final subTextColor = isDark
        ? ModernTheme.darkTextSecondary
        : ModernTheme.lightTextSecondary;

    return Dismissible(
      key: dismissKey,
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismiss(),
      background: Container(
        decoration: BoxDecoration(
          color: ModernTheme.errorRed.withOpacity(0.2),
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.delete_rounded, color: ModernTheme.errorRed),
      ),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: surfaceColor, // Warna kartu berubah
          borderRadius: BorderRadius.circular(20),
          border: isToday
              ? Border.all(
                  color: ModernTheme.primaryBlue.withOpacity(0.3),
                  width: 1.5,
                )
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(
                isDark ? 0.2 : 0.04,
              ), // Shadow lebih gelap di dark mode
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Status Indicator
            Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: isToday
                    ? ModernTheme.primaryBlue
                    : subTextColor.withOpacity(0.3),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(width: 16),

            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: titleColor, // Warna teks berubah
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time_filled_rounded,
                        size: 14,
                        color: isToday ? ModernTheme.primaryBlue : subTextColor,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        DateFormat('HH:mm · EEE, d MMM').format(dateTime),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: isToday
                              ? ModernTheme.primaryBlue
                              : subTextColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
