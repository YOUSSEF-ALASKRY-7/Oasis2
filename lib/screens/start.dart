import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:flutter/material.dart';
import 'package:oisis2/screens/introductionScreens.dart';

class Start extends StatefulWidget {
  const Start({super.key});

  @override
  State<Start> createState() => _StartState();
}

class _StartState extends State<Start> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 4));
    Get.off(() => const Introduction());
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5DC),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset('assets/images/oasis logo.png'),
            ),
            const SizedBox(height: 16),
            const Text(
              'Oasis Shopping',
              style: TextStyle(
                color: Color(0xFF1B1D0E),
                fontSize: 36,
              ),
            ),
            const Text(
              'The Digital Curator',
              style: TextStyle(
                color: Color(0xFF74796C),
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 32),
            LoadingAnimationWidget.discreteCircle(
              secondRingColor: Colors.green,
              thirdRingColor: Colors.lime,
              color: Colors.white,
              size: 30,
            ),
            const SizedBox(height: 16),
            const Text(
              'Loading Luxury',
              style: TextStyle(
                color: Color(0xFF43483D),
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}