import 'package:flutter/material.dart';
import 'package:nurik/screens/main_screen.dart';
import 'package:nurik/screens/onboarding_screen.dart';
import 'package:nurik/services/storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await storageService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isSubscribed = storageService.isSubscribed;

    return MaterialApp(
      title: 'AI Assistant',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        fontFamily: 'Gilroy',
        scaffoldBackgroundColor: const Color(0xFF0F0F1E),
        primaryColor: const Color(0xFF6A11CB),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF6A11CB),
          secondary: Color(0xFF2575FC),
          surface: Color(0xFF1E1E2C),
          surfaceContainerHighest: Color(0xFF2A2A3D),
        ),
        useMaterial3: true,
      ),
      home: isSubscribed ? const MainScreen() : const OnboardingScreen(),
    );
  }
}
