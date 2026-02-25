import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:schedule_app_generator/firebase_options.dart'; // Pastikan file ini ada
import 'package:schedule_app_generator/providers/schedule_provider.dart';
import 'package:schedule_app_generator/auth/login_screen.dart';
import 'package:schedule_app_generator/screen/home_screen.dart';
import 'package:schedule_app_generator/theme/app_theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/date_symbol_data_local.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // --- PERBAIKAN DI SINI ---
  // Kita harus inisialisasi Firebase sebelum menjalankan aplikasi
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // -------------------------

  await initializeDateFormatting('id', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => ScheduleProvider())],
      child: Consumer<ScheduleProvider>(
        builder: (context, scheduleProvider, child) {
          return MaterialApp(
            title: 'Schedule App Generator',
            debugShowCheckedModeBanner: false,
            themeMode: scheduleProvider.themeMode,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            home: StreamBuilder<User?>(
              stream: FirebaseAuth.instance.authStateChanges(),
              builder: (context, snapshot) {
                // Menangani status loading saat mengecek login
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Scaffold(
                    backgroundColor:
                        scheduleProvider.themeMode == ThemeMode.dark
                        ? const Color(0xFF131B2E)
                        : const Color(0xFFF5F0E8),
                    body: Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: scheduleProvider.themeMode == ThemeMode.dark
                              ? const Color(0xFFC9A84C)
                              : const Color(0xFF2D4A3E),
                        ),
                      ),
                    ),
                  );
                }

                // Jika user sudah login (data ada), masuk ke HomeScreen
                if (snapshot.hasData) {
                  return const HomeScreen();
                }

                // Jika belum login, masuk ke LoginScreen
                return const LoginScreen();
              },
            ),
          );
        },
      ),
    );
  }
}
