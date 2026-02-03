import 'package:flutter/material.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/sheets/screens/sheets_list_screen.dart';
import '../../features/payments/screens/payment_screen.dart';
import '../../features/payments/screens/payment_methods_screen.dart';

class AppRouter {
  static const String initialRoute = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String sheets = '/sheets';
  static const String payments = '/payments';
  static const String paymentMethods = '/payment-methods';

  static Map<String, WidgetBuilder> get routes {
    return {
      initialRoute: (context) => const LoginScreen(),
      login: (context) => const LoginScreen(),
      register: (context) => const RegisterScreen(),
      home: (context) => const HomeScreen(),
      sheets: (context) => const SheetsListScreen(),
      payments: (context) => const PaymentScreen(),
      paymentMethods: (context) => const PaymentMethodsScreen(),
    };
  }
}

