import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Matching the dark forest green background from your screenshot
      backgroundColor: const Color(0xFF0C2417),
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Spacer(),

              // 1. Larger Logo Container with Glow Effect
              Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(36),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFE5C158).withOpacity(0.15),
                      blurRadius: 30,
                      spreadRadius: 5,
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(36),
                  child: Image.asset(
                    'assets/icon/BRUR.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // 2. Centered University Title (Bengali)
              const Text(
                "বেগম রোকেয়া বিশ্ববিদ্যালয়, রংপুর",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(height: 6),

              // 3. App Title (English)
              const Text(
                "BRUR Campus",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFE5C158), // Gold accent
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),

              const SizedBox(height: 14),

              // 4. Unique Motto Badge (Tailored for BRURians)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFE5C158).withOpacity(0.12), // Subtle Gold Tint
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: const Color(0xFFE5C158).withOpacity(0.3),
                    width: 1,
                  ),
                ),
                child: const Text(
                  "One Campus • One App • Infinite Possibilities",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color.fromRGBO(113, 255, 255, 1.0),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ),

              const Spacer(),

              // 5. Infinity Loader
              SizedBox(
                width: 100,
                height: 100,
                child: Lottie.asset(
                  'assets/lottie/Infinity Loader.json',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFFE5C158),
                      strokeWidth: 2.5,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // 6. Version Text
              const Text(
                "Version 1.0.0",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 12,
                  letterSpacing: 0.8,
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