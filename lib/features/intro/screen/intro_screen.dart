import 'package:flutter/material.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/intro/controller/intro_controller.dart';
import 'package:get/get.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<IntroController>();
    final h = MediaQuery.of(context).size.height;
    
    // Page data matching the original design
    final List<Map<String, String>> pages = [
      {
        'bgImage': 'images/intro1.png',
        'iconImage': 'images/Transfer Document icon.png',
        'title': 'Order for Food',
        'description': 'Choose from a wide selection of cuisines including South Indian, Chinese, Continental, and more—customized to your taste.',
      },
      {
        'bgImage': 'images/intro2.png',
        'iconImage': 'images/Vector.png',
        'title': 'Easy Payment',
        'description': 'Choose from multiple secure methods: UPI, debit/credit cards, cash on delivery, Gpay, Phone Pay or Paytm.',
      },
      {
        'bgImage': 'images/inttro3.png',
        'iconImage': 'images/Vector-1.png',
        'title': 'Fast Delivery',
        'description': 'Our service ensures fast delivery, fresh ingredients, and hygienic packaging for a satisfying dining experience.',
      },
    ];

    return Scaffold(
      backgroundColor: Scolors.surface,
      body: PageView.builder(
        controller: controller.pageController,
        itemCount: pages.length,
        onPageChanged: (index) {
          controller.setCurrentPage(index);
        },
        itemBuilder: (context, index) {
          final page = pages[index];
          return Stack(
            children: [
              // Background Image (slides together with swipe)
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: Container(
                  height: h * 0.61,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(page['bgImage']!),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),

              // Bottom Content Card (slides together with swipe)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  height: h * 0.50,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Scolors.orange,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    bottom: true,
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 30),
                          Image(
                            image: AssetImage(page['iconImage']!),
                            height: 48,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.fastfood,
                                color: Scolors.white,
                                size: 40,
                              );
                            },
                          ),
                          const SizedBox(height: 10),
                          Text(
                            page['title']!,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Scolors.white,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Text(
                              page['description']!,
                              style: const TextStyle(
                                fontSize: 15,
                                color: Scolors.white,
                              ),
                              textAlign: TextAlign.justify,
                            ),
                          ),
                          
                          // Indicator Dots (Reactive to swipe changes)
                          Obx(() => Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(3, (dotIndex) {
                              final isActive = dotIndex == controller.currentPage.value;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                margin: const EdgeInsets.symmetric(horizontal: 2.5),
                                height: 10,
                                width: 25,
                                decoration: BoxDecoration(
                                  color: isActive
                                      ? Scolors.activeDot
                                      : Scolors.white,
                                  borderRadius: BorderRadius.circular(50),
                                ),
                              );
                            }),
                          )),
                          
                          const SizedBox(height: 20),
                          
                          // Next Page Button (Reactive indicator matching button text change)
                          Obx(() => ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Scolors.surface,
                              foregroundColor: Scolors.black,
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: () {
                              controller.nextPage();
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(
                                top: 10,
                                bottom: 10,
                                left: 32,
                                right: 25,
                              ),
                              child: Text(
                                controller.currentPage.value == pages.length - 1
                                    ? "Get Started"
                                    : "Next",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Scolors.black,
                                ),
                              ),
                            ),
                          )),
                          const SizedBox(height: 15),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              
              // Skip Button
              Positioned(
                right: 25,
                top: h * 0.52,
                child: TextButton(
                  onPressed: () {
                    controller.skipIntro();
                  },
                  child: const Text(
                    "skip",
                    style: TextStyle(
                      fontSize: 16,
                      color: Scolors.white,
                      decoration: TextDecoration.underline,
                      decorationThickness: 2,
                      decorationColor: Scolors.white,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
