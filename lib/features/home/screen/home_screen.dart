import 'package:flutter/material.dart';
import 'package:foodies/core/commonwidgets/custom_loader.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/home/controller/home_controller.dart';
import 'package:foodies/features/home/screen/widgets/home_header.dart';
import 'package:foodies/features/home/screen/widgets/home_content.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: Scolors.background,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const CustomLoader();
        }

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              HomeHeader(controller: controller),

              Transform.translate(
                offset: const Offset(0, -40),
                child: HomeContent(controller: controller),
              ),
            ],
          ),
        );
      }),
    );
  }
}
