import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final String currentPage;
  const BottomNav({super.key, required this.currentPage});

  void _navigate(BuildContext context, String route) {
    if (ModalRoute.of(context)?.settings.name == route) return;

    Navigator.pushReplacementNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _currentIndex(),
      type: BottomNavigationBarType.fixed,
      onTap: (index) {
        switch (index) {
          case 0:
            _navigate(context, '/');
            break;
          case 1:
            _navigate(context, '/promo');
            break;
          case 2:
            _navigate(context, '/orders');
            break;
          case 3:
            _navigate(context, '/chat');
            break;
          case 4:
            _navigate(context, '/profile');
            break;
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Beranda',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_offer),
          label: 'Promo',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.receipt_long),
          label: 'Pesanan',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat_bubble_outline),
          label: 'Chat',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Akun',
        ),
      ],
    );
  }

  int _currentIndex() {
    switch (currentPage) {
      case 'Promo':
        return 1;
      case 'Orders':
        return 2;
      case 'Chat':
        return 3;
      case 'Profile':
        return 4;
      default:
        return 0; // Home
    }
  }
}
