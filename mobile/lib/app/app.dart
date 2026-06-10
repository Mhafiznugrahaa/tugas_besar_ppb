import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/progress_provider.dart';
import '../providers/vocab_provider.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/vocabulary/vocabulary_screen.dart';
import '../screens/error_learning/error_learning_screen.dart';
import '../screens/documentation/documentation_screen.dart';
import '../screens/quiz/quiz_screen.dart';
import '../screens/quiz/quiz_result_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/fcm/fcm_status_screen.dart';
import 'theme.dart';

class ITEnglishLearnApp extends StatelessWidget {
  const ITEnglishLearnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
        ChangeNotifierProvider(create: (_) => VocabProvider()),
      ],
      child: MaterialApp(
        title: 'ITEnglishLearn',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const _AppRoot(),
        routes: {
          '/onboarding': (_) => const OnboardingScreen(),
          '/login': (_) => const LoginScreen(),
          '/register': (_) => const RegisterScreen(),
          '/home': (_) => const HomeScreen(),
          '/vocabulary': (_) => const VocabularyScreen(),
          '/error-learning': (_) => const ErrorLearningScreen(),
          '/documentation': (_) => const DocumentationScreen(),
          '/quiz': (_) => const QuizScreen(),
          '/quiz-result': (_) => const QuizResultScreen(),
          '/profile': (_) => const ProfileScreen(),
          '/fcm-status': (_) => const FcmStatusScreen(),
        },
      ),
    );
  }
}

/// Widget root yang mengecek sesi Firebase yang sudah ada.
/// Jika sesi aktif → langsung ke HomeScreen; jika tidak → ke OnboardingScreen.
class _AppRoot extends StatefulWidget {
  const _AppRoot();

  @override
  State<_AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<_AppRoot> {
  bool _checking = true;

  @override
  void initState() {
    super.initState();
    _checkSession();
  }

  Future<void> _checkSession() async {
    final auth = context.read<AuthProvider>();
    final hasSession = await auth.checkExistingSession();
    if (!mounted) return;
    setState(() => _checking = false);
    if (hasSession) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      Navigator.pushReplacementNamed(context, '/onboarding');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Tampilkan splash sederhana selama cek sesi
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text('💻', style: TextStyle(fontSize: 64)),
            SizedBox(height: 16),
            Text(
              'ITEnglishLearn',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 32),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
