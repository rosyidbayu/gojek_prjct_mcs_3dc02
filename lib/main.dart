import 'package:flutter/material.dart';

// pages
import 'pages/login/login_page.dart';
import 'pages/home/home_page.dart';
import 'pages/gofood/gofood_page.dart';
import 'pages/booking/booking_page.dart';
import 'pages/orders/orders_page.dart';
import 'pages/promo/promo_page.dart';
import 'pages/profiles/profile_page.dart';
import 'pages/chat/chat_page.dart';
import 'pages/gotagihan/gotagihan_page.dart';
import 'pages/gomart/gomart_page.dart';



void main() {
  runApp(const GojekApp());
}

class GojekApp extends StatelessWidget {
  const GojekApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gojek Clone',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
      ),

      // HOME
      initialRoute: '/login',

      // ROUTES TANPA PARAM
      routes: {
        '/login': (context) => const LoginPage(),
        '/': (context) => const HomePage(),
        '/gofood': (context) => const GoFoodPage(),
        '/orders': (context) => const OrdersPage(),
        '/chat': (context) => const ChatPage(),
        '/promo': (context) => const PromoPage(),
        '/profile': (context) => const ProfilePage(),
        '/gotagihan': (context) => const GoTagihanPage(),
        '/gomart': (context) => const GoMartPage(),

      },

      // ROUTE DENGAN PARAM
      onGenerateRoute: (settings) {
        if (settings.name == '/booking') {
          final args = settings.arguments as Map<String, dynamic>?;

          return MaterialPageRoute(
            builder: (_) => BookingPage(
              serviceType: args?['service'] ?? 'GoRide',
            ),
          );
        }
        return null;
      },
    );
  }
}
