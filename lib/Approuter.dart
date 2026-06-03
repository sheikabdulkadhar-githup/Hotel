import 'package:foodies/core/routes/app_routes.dart';
import 'package:foodies/core/routes/bindings/auth_bindings.dart';
import 'package:foodies/core/routes/bindings/cart_bindings.dart';
import 'package:foodies/core/routes/bindings/chat_bindings.dart';
import 'package:foodies/core/routes/bindings/home_bindings.dart';
import 'package:foodies/core/routes/bindings/intro_bindings.dart';
import 'package:foodies/core/routes/bindings/menu_bindings.dart';
import 'package:foodies/core/routes/bindings/order_bindings.dart';
import 'package:foodies/core/routes/bindings/profile_bindings.dart';
import 'package:foodies/core/routes/bindings/search_bindings.dart';
import 'package:foodies/core/routes/bindings/main_navigation_bindings.dart';
import 'package:foodies/features/auth/controller/auth_controller.dart';
import 'package:foodies/features/auth/screen/auth_screen.dart';
import 'package:foodies/features/cart/screen/cart_screen.dart';
import 'package:foodies/features/chat/screen/chat_screen.dart';
import 'package:foodies/features/home/screen/home_screen.dart';
import 'package:foodies/features/intro/screen/intro_screen.dart';
import 'package:foodies/features/intro/screen/splash_screen.dart';
import 'package:foodies/features/menu/screen/menu_screen.dart';
import 'package:foodies/features/order/screen/order_screen.dart';
import 'package:foodies/features/order/screen/selected_screen.dart';
import 'package:foodies/features/profile/screen/profile_screen.dart';
import 'package:foodies/features/search/screen/search_screen.dart';
import 'package:foodies/features/main_navigation/screen/main_navigation_screen.dart';
import 'package:get/get.dart';

List<GetPage> Approuter() => [
  // Intro Pages
  GetPage(
    name: AppRoutes.splash,
    page: () => const SplashScreen(),
    binding: IntroBindings(),
  ),
  GetPage(
    name: AppRoutes.intro,
    page: () => const IntroScreen(),
    binding: IntroBindings(),
  ),
  GetPage(
    name: AppRoutes.intro1,
    page: () => const IntroScreen(),
    binding: IntroBindings(),
    transition: Transition.rightToLeft,
    transitionDuration: const Duration(milliseconds: 500),
  ),
  GetPage(
    name: AppRoutes.intro2,
    page: () => const IntroScreen(),
    binding: IntroBindings(),
    transition: Transition.rightToLeft,
    transitionDuration: const Duration(milliseconds: 500),
  ),
  GetPage(
    name: AppRoutes.intro3,
    page: () => const IntroScreen(),
    binding: IntroBindings(),
    transition: Transition.rightToLeft,
    transitionDuration: const Duration(milliseconds: 500),
  ),
  
  // Auth Pages
  GetPage(
    name: AppRoutes.login,
    page: () => const AuthScreen(),
    binding: AuthBindings(),
  ),
  GetPage(
    name: AppRoutes.signup,
    page: () {
      final controller = Get.find<AuthController>();
      controller.setAuthMode(AuthMode.signup);
      return const AuthScreen();
    },
    binding: AuthBindings(),
    transition: Transition.cupertino,
    transitionDuration: const Duration(seconds: 1),
  ),
  
  // Main Navigation with Bottom Navbar
  GetPage(
    name: AppRoutes.start,
    page: () => const MainNavigationScreen(),
    binding: MainNavigationBindings(),
    transition: Transition.cupertino,
    transitionDuration: const Duration(seconds: 1),
  ),
  
  // Main App Pages
  GetPage(
    name: AppRoutes.home,
    page: () => const HomeScreen(),
    binding: HomeBindings(),
    transition: Transition.cupertino,
    transitionDuration: const Duration(seconds: 1),
  ),
  GetPage(
    name: AppRoutes.cart,
    page: () => const CartScreen(),
    binding: CartBindings(),
  ),
  GetPage(
    name: AppRoutes.profile,
    page: () => const ProfileScreen(),
    binding: ProfileBindings(),
  ),
  GetPage(
    name: AppRoutes.chat,
    page: () => const ChatScreen(),
    binding: ChatBindings(),
  ),
  
  // Menu Pages
  GetPage(
    name: AppRoutes.menu,
    page: () => const MenuScreen(),
    binding: MenuBindings(),
  ),
  GetPage(
    name: AppRoutes.dish,
    page: () => const MenuScreen(),
    binding: MenuBindings(),
    transition: Transition.cupertino,
    transitionDuration: const Duration(seconds: 1),
  ),
  GetPage(
    name: AppRoutes.selected,
    page: () => const SelectedScreen(),
    binding: OrderBindings(),
    transition: Transition.cupertino,
    transitionDuration: const Duration(seconds: 1),
  ),
  GetPage(
    name: AppRoutes.order,
    page: () => const OrderScreen(),
    binding: OrderBindings(),
    transition: Transition.cupertino,
    transitionDuration: const Duration(seconds: 1),
  ),
  
  // Search Pages
  GetPage(
    name: AppRoutes.search,
    page: () => const SearchScreen(),
    binding: SearchBindings(),
  ),
];
