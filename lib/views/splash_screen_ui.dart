// ignore_for_file: deprecated_member_use

import 'dart:async';
import 'package:flutter/material.dart';
import 'car_input_ui.dart';

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const CarInputUi()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF04182B),
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            children: [
              const Spacer(flex: 3),
              Image.asset(
                'assets/images/payment.png',
                width: 160,
              ),
              const SizedBox(height: 20),
              const Text(
                'คำนวณงวดรถ',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'CAR INSTALLMENTS',
                style: TextStyle(
                  fontSize: 15,
                  letterSpacing: 1.2,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 28),
              const CircularProgressIndicator(
                color: Colors.white,
              ),
              const Spacer(flex: 3),
              const Text(
                'Created by NinniN SAU',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6488EA),
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Southeast Asia University',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6488EA),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
