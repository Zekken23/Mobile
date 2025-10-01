import 'package:flutter/material.dart';
import 'package:assigment1topik2/screens/login_page.dart';
import 'package:assigment1topik2/screens/onboarding.dart';
import 'package:assigment1topik2/screens/signup.dart';
import 'package:assigment1topik2/screens/splash_screen.dart';
import 'package:assigment1topik2/screens/dashboard_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sepatu Culture',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/dashboard': (context) =>  const DashboardScreen(),
      },
    );
  }
}