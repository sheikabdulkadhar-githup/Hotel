import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:foodies/core/commonwidgets/custom_loader.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/auth/screen/widgets/auth_background.dart';
import 'package:foodies/features/intro/controller/intro_controller.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Access controller to initiate splash screen timer
    Get.find<IntroController>();
    FlutterNativeSplash.remove();

    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Scolors.background,
      body: Column(
        children: [
          Image.asset(
            "images/welcome.png",
            width: w * 1.2,
            fit: BoxFit.contain,
          ),

          Expanded(
            child: Image.asset(
              "images/frontlook.png",
              width: w * 1.2,
              fit: BoxFit.contain,
            ),
          ),

          const CustomLoader(color: Scolors.white),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
