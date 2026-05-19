import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/home_screen.dart';
import 'screens/product_details.dart';

void main() {
  runApp(const CoffeeShopApp());
}

class CoffeeShopApp extends StatelessWidget {
  const CoffeeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: '/welcome',

      routes: {
        '/welcome': (context) => const CoffeeTimeLandingScreen(),
        '/home': (context) => const MenuScreen(),
        '/details': (context) => const CoffeeDetailsPage(),
      },
    );
  }
}
