import 'package:flutter/material.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/splash/splash_screen.dart';
// import '../features/onboarding/onboarding_screen.dart';
import '../features/auth/login_screen.dart';
import '../features/auth/otp_screen.dart';
import '../features/home/home_screen.dart';
import '../features/products/products_screen.dart';
// import '../features/shop/shop_screen.dart';
// import '../features/community/community_screen.dart';
// import '../features/care/care_screen.dart';

class AppRoutes {
  // Named route constants
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String otp = '/otp';
  static const String home = '/home';
  static const String products = '/products';
  static const String shop = '/shop';
  static const String community = '/community';
  static const String care = '/care';

  // Route Map
  static Map<String, WidgetBuilder> routes = {
    splash: (context) => const SplashScreen(),
    onboarding: (context) => const OnboardingScreen(),
    login: (context) => const LoginScreen(),
    otp: (context) => const OTPScreen(phoneNumber: '',),
    home: (context) => const HomeScreen(),
    products: (context) => const ProductsScreen(),
    // shop: (context) => const ShopScreen(),
    // community: (context) => const CommunityScreen(),
    // care: (context) => const CareScreen(),
  };
}
