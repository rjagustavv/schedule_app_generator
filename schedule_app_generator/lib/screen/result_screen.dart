import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:schedule_app_generator/screen/home_screen.dart'; // Import untuk akses ModernTheme

class ResultScreen extends StatefulWidget {
  final String content;
  const ResultScreen({super.key, required this.content});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen>
    with SingleTickerProviderStateMixin {
  bool _copied = false;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.1), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
        );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    super.dispose();
  }

  Future<void> _copyToClipboard() async {
    await Clipboard.setData(ClipboardData(text: widget.content));
    setState(() => _copied = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Insights copied to clipboard!'),
        backgroundColor: ModernTheme.primaryBlue,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(20),
        duration: const Duration(seconds: 2),
      ),
    );
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    // Deteksi Dark Mode (bisa ambil dari context tema atau manual cek)
    final isDark = Theme.of(context).brightness == Brightness.dark;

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

    return Scaffold(
      backgroundColor: bgColor,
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
          'AI Analysis',
          style: TextStyle(
            color: textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _copyToClipboard,
            icon: Icon(
              _copied ? Icons.check_rounded : Icons.copy_rounded,
              color: _copied ? Colors.green : ModernTheme.primaryBlue,
              size: 22,
            ),
            tooltip: 'Copy Content',
          ),
        ],
      ),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SlideTransition(
          position: _slideAnim,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ─── Header Banner ─────────────────────────────────────────
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        ModernTheme.primaryBlue,
                        const Color(0xFF3B82F6),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: ModernTheme.primaryBlue.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.auto_awesome,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Smart Schedule',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Optimized plan based on your tasks',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // ─── Content Body ──────────────────────────────────────────
                // Membungkus teks hasil generate dalam kartu yang rapi
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: surfaceColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(isDark ? 0.2 : 0.03),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: MarkdownLikeViewer(
                    text: widget.content,
                    textColor: textPrimary,
                    subTextColor: textSecondary,
                    bulletColor: ModernTheme.primaryBlue,
                  ),
                ),

                // Footer space
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// CUSTOM MARKDOWN VIEWER WIDGET
// ─────────────────────────────────────────────
// Widget pintar untuk merender teks polos menjadi tampilan yang cantik
class MarkdownLikeViewer extends StatelessWidget {
  final String text;
  final Color textColor;
  final Color subTextColor;
  final Color bulletColor;

  const MarkdownLikeViewer({
    super.key,
    required this.text,
    required this.textColor,
    required this.subTextColor,
    required this.bulletColor,
  });

  @override
  Widget build(BuildContext context) {
    // Memecah teks per baris
    final lines = text.split('\n');
    final widgets = <Widget>[];

    for (var line in lines) {
      String trimmed = line.trim();
      if (trimmed.isEmpty) {
        widgets.add(const SizedBox(height: 12)); // Spasi antar paragraf
        continue;
      }

      // 1. Heading (## Judul)
      if (trimmed.startsWith('##') ||
          trimmed.startsWith('**') && trimmed.endsWith('**')) {
        String cleanText = trimmed
            .replaceAll('#', '')
            .replaceAll('*', '')
            .trim();
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(
              cleanText,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: textColor,
                height: 1.3,
              ),
            ),
          ),
        );
      }
      // 2. Bullet Points (- Point)
      else if (trimmed.startsWith('- ') ||
          trimmed.startsWith('• ') ||
          trimmed.startsWith('* ')) {
        String cleanText = trimmed.substring(1).trim();
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 6, right: 12),
                  child: CircleAvatar(radius: 3, backgroundColor: bulletColor),
                ),
                Expanded(
                  child: Text(
                    _cleanBold(cleanText),
                    style: TextStyle(
                      fontSize: 15,
                      color: subTextColor,
                      height: 1.6,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
      // 3. Numbered List (1. Point)
      else if (RegExp(r'^\d+\.').hasMatch(trimmed)) {
        int dotIndex = trimmed.indexOf('.');
        String number = trimmed.substring(0, dotIndex + 1);
        String cleanText = trimmed.substring(dotIndex + 1).trim();
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  child: Text(
                    number,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: bulletColor,
                      fontSize: 15,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    _cleanBold(cleanText),
                    style: TextStyle(
                      fontSize: 15,
                      color: subTextColor,
                      height: 1.6,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
      // 4. Paragraf Biasa
      else {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Text(
              _cleanBold(trimmed),
              style: TextStyle(fontSize: 15, color: subTextColor, height: 1.6),
            ),
          ),
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  // Fungsi helper untuk menghilangkan formatting bold markdown (**) sederhana
  String _cleanBold(String text) {
    return text.replaceAll('**', '');
  }
}
