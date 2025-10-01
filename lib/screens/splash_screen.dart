import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Membuat timer untuk pindah ke halaman onboarding setelah 3 detik
    Timer(const Duration(seconds: 3), () {
      // Menggunakan pushReplacementNamed agar pengguna tidak bisa kembali ke splash screen
      Navigator.pushReplacementNamed(context, '/onboarding');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Atur warna background menjadi biru
      backgroundColor: const Color(0xFF2596be),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Menampilkan logo dari assets
            Image.asset(
              'lib/images/logosepatuculture.png',
              width: 250,
            ),
            const SizedBox(height: 20),
            // Menampilkan teks di bawah logo
            const Text(
              "By : Muhammad Yusron AL Ghoni",
              style: TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}