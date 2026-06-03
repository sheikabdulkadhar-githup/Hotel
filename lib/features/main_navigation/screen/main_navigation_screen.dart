import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:foodies/core/theme/scolors.dart';
import 'package:foodies/features/home/screen/home_screen.dart';
import 'package:foodies/features/cart/screen/cart_screen.dart';
import 'package:foodies/features/chat/screen/chat_screen.dart';
import 'package:foodies/features/profile/screen/profile_screen.dart';
import 'package:foodies/features/main_navigation/controller/main_navigation_controller.dart';
import 'package:get/get.dart';

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MainNavigationController>();

    final List<IconData> icons = [
      Icons.home,
      Icons.shopping_cart,
      Icons.help,
      Icons.person,
    ];

    final List<Widget> screens = [
      const HomeScreen(),
      const CartScreen(),
      const ChatScreen(),
      const ProfileScreen(),
    ];

    return Obx(() {
      final index = controller.currentIndex.value;
      
      return Scaffold(
        extendBody: true,
        body: screens[index],
        bottomNavigationBar: CurvedNavigationBar(
          items: List.generate(icons.length, (iconIndex) {
            return Icon(
              icons[iconIndex],
              color: index == iconIndex
                  ? Scolors.orange
                  : Scolors.white,
              size: 32,
            );
          }),
          color: Scolors.orange,
          animationCurve: Curves.easeInOut,
          animationDuration: const Duration(milliseconds: 500),
          buttonBackgroundColor: Scolors.white,
          backgroundColor: Scolors.transparent,
          height: 75,
          index: index,
          onTap: (value) {
            controller.changeIndex(value);
          },
        ),
      );
    });
  }
}
