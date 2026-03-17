import 'package:flutter/material.dart';
import '../utils/splash_screen.dart';
import '../views/registration/welcome_screen.dart';
import '../views/registration/phone_input_screen.dart';
import '../views/registration/otp_verification_screen.dart';
import '../views/registration/verified_screen.dart';
import '../views/registration/basic_details_screen.dart';
import '../views/registration/additional_info_screen.dart';
import '../views/dashboard/dashboard_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String phoneInput = '/phone_input';
  static const String otpVerification = '/otp_verification';
  static const String verified = '/verified';
  static const String basicDetails = '/basic_details';
  static const String additionalInfo = '/additional_info';
  static const String dashboard = '/dashboard';
}

class AppRouter {
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case AppRoutes.welcome:
        return MaterialPageRoute(builder: (_) => const WelcomeScreen());
      case AppRoutes.phoneInput:
        return MaterialPageRoute(builder: (_) => const PhoneInputScreen());
      case AppRoutes.otpVerification:
        // Extract arguments for OTP Screen
        if (settings.arguments is String) {
          final phoneNumber = settings.arguments as String;
          return MaterialPageRoute(
            builder: (_) => OtpVerificationScreen(phoneNumber: phoneNumber),
          );
        }
        return _errorRoute();
      case AppRoutes.verified:
        return MaterialPageRoute(builder: (_) => const VerifiedScreen());
      case AppRoutes.basicDetails:
        return MaterialPageRoute(builder: (_) => const BasicDetailsScreen());
      case AppRoutes.additionalInfo:
        return MaterialPageRoute(builder: (_) => const AdditionalInfoScreen());
      case AppRoutes.dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(title: const Text('Error')),
          body: const Center(
            child: Text('Page not found'),
          ),
        );
      },
    );
  }
}
