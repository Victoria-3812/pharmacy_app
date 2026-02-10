import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 TOP BAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              color: Colors.white,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LEFT SIDE (LOGO)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'PHARMED',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF0A7C66),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Pharmacy & Medical Health Care',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // RIGHT SIDE (LANGUAGE)
                  Row(
                    children: [
                      TextButton(onPressed: () {}, child: const Text('EN')),
                      const Text('|'),
                      TextButton(onPressed: () {}, child: const Text('SW')),
                    ],
                  ),
                ],
              ),
            ),

            // 🔹 HERO SECTION
            Expanded(
              child: Stack(
                children: [
                  // Background Image
                  Image.asset(
                    'assets/images/pharmacy.jpg',
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  // Dark overlay
                  Container(
                    color: Colors.black.withOpacity(0.35),
                  ),

                  // Center animated text
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: AnimatedTextKit(
                        animatedTexts: [
                          TypewriterAnimatedText(
                            'Stay Healthy With Our\nQuality Medical Products',
                            textStyle: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            speed: const Duration(milliseconds: 120),
                          ),
                        ],
                        repeatForever: true,
                        pause: const Duration(milliseconds: 600),
                        displayFullTextOnTap: true,
                      ),
                    ),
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
