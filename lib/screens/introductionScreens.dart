import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:oisis2/screens/auth/login/login_screen.dart';

class Introduction extends StatefulWidget {
  const Introduction({super.key});

  @override
  State<Introduction> createState() => _IntroductionState();
}

class _IntroductionState extends State<Introduction> {
  final PageDecoration _pageDecoration = PageDecoration(
    titleTextStyle: const TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.bold,
      color: Color(0xFF1B1D0E),
    ),
    bodyTextStyle: const TextStyle(
      fontSize: 14,
      color: Color(0xFF74796C),
    ),
    titlePadding: const EdgeInsets.only(top: 16, bottom: 8),
    bodyPadding: const EdgeInsets.symmetric(horizontal: 24),
    contentMargin: const EdgeInsets.symmetric(horizontal: 16),
    imagePadding: const EdgeInsets.only(top: 40),
    imageAlignment: Alignment.center,
    boxDecoration: const BoxDecoration(
      color: Color(0xFFF5F5DC),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IntroductionScreen(
          pages: [
            PageViewModel(
              decoration: _pageDecoration,
              title: "Welcome to Oasis Shopping",
              body: 'Your digital destination for luxury shopping \nDiscover carefully curated products\nthat match your lifestyle.',
              image: Center(child: Image.asset('assets/images/camel1.png')),
            ),
            PageViewModel(
              decoration: _pageDecoration,
              title: "Effortless Shopping Experience",
              body: 'A simple and intuitive interface \nBrowse, select, and order\nin just a few steps.',
              image: Center(child: Image.asset('assets/images/camal2.png')),
            ),
            PageViewModel(
              decoration: _pageDecoration,
              title: "Deals, Payments & Easy Returns",
              body: 'Exclusive discounts & daily offers \nFast and secure payments,\nwith hassle-free returns.',
              image: Center(child: Image.asset('assets/images/camal3.png')),
            ),
          ],
          showNextButton: true,
          showDoneButton: true,
          showSkipButton: true,
          next: const Text("Next"),
          skip: const Text("Skip"),
          done: const Text("Done"),
          onDone: () {
            Get.off(() => LoginScreen());
          },
          onSkip: () {
            Get.off(() => LoginScreen());
          },
          dotsDecorator: DotsDecorator(
            size: const Size.square(8.0),
            color: const Color(0xFF74796C).withOpacity(0.4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25.0),
            ),
            activeSize: const Size(24.0, 8.0),
            activeColor: const Color(0xFF43483D),
            activeShape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25.0),
            ),
            spacing: const EdgeInsets.symmetric(horizontal: 4.0),
          ),
        ),
      ),
    );
  }
}