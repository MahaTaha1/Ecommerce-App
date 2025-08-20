import 'package:flutter/material.dart';
import 'package:session_10/app_routs.dart';
import 'package:session_10/cart.dart';
import 'package:session_10/favorits.dart';
import 'package:session_10/login_screen.dart';
import 'package:session_10/navigation_screen.dart';
import 'package:session_10/product_details_screen.dart';
import 'package:session_10/product_screen.dart';
import 'package:session_10/profile.dart';
import 'package:session_10/signup_screen.dart';
import 'package:session_10/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (context) => SplashScreen(),
        AppRoutes.login: (context) => LoginScreen(),
        AppRoutes.product: (context) => ProductScreen(),
        AppRoutes.productDetails: (context) => ProductDetailsScreen(),
        AppRoutes.cart: (context) => CartScreen(),
        AppRoutes.favorits: (context) => FavoritsScreen(),
        AppRoutes.profile: (context) => ProfileScreen(),
        AppRoutes.navigation: (context) => NavigationScreen(),
        AppRoutes.signup: (context) => SignupScreen(),
      },
    );
  }
}
