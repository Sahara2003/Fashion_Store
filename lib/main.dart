import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/cart_provider.dart';

import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/logout_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/product_list_screen.dart';

import 'services/firebase_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await FirebaseService.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Trend Lab',

        theme: ThemeData(
          primarySwatch: Colors.brown,
          scaffoldBackgroundColor: const Color(0xFFF5F1EB),
        ),

        initialRoute: '/login',

        routes: {
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/home': (context) => const HomeScreen(),
          '/cart': (context) => const CartScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/logout': (context) => const LogoutScreen(),
          '/splash': (context) => const SplashScreen(),
        },

        onGenerateRoute: (settings) {
          if (settings.name == '/checkout') {
            final totalAmount =
                settings.arguments as double? ?? 0.0;

            return MaterialPageRoute(
              builder: (_) => CheckoutScreen(
                totalAmount: totalAmount,
              ),
            );
          }

          if (settings.name == '/product-detail') {
            final productId =
                settings.arguments as String? ?? '';

            return MaterialPageRoute(
              builder: (_) => ProductDetailScreen(
                productId: productId,
              ),
            );
          }

          if (settings.name == '/product-list') {
            final category =
                settings.arguments as String?;

            return MaterialPageRoute(
              builder: (_) => ProductListScreen(
                categoryFilter: category,
              ),
            );
          }

          return null;
        },
      ),
    );
  }
}