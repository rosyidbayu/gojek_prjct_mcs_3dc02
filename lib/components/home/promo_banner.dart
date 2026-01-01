import 'dart:async';
import 'package:flutter/material.dart';

class PromoBanner extends StatefulWidget {
  const PromoBanner({super.key});

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  final List<_BannerItem> banners = const [
    _BannerItem(
      title: 'Diskon 50% GoFood',
      subtitle: 'Khusus pengguna baru',
      gradient: [Color(0xFFEF4444), Color(0xFFF97316)],
      image:
          'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
    ),
    _BannerItem(
      title: 'GoRide Hemat',
      subtitle: 'Potongan Rp10.000',
      gradient: [Color(0xFF22C55E), Color(0xFF10B981)],
      image:
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64',
    ),
    _BannerItem(
      title: 'GoPay Cashback',
      subtitle: 'Hingga 100%',
      gradient: [Color(0xFF3B82F6), Color(0xFF6366F1)],
      image:
          'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d',
    ),
  ];

  int current = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 4), (_) {
      setState(() {
        current = (current + 1) % banners.length;
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = banners[current];

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              final offsetAnimation = Tween<Offset>(
                begin: const Offset(1, 0),
                end: Offset.zero,
              ).animate(animation);
              return SlideTransition(
                position: offsetAnimation,
                child: FadeTransition(opacity: animation, child: child),
              );
            },
            child: Container(
              key: ValueKey(current),
              height: 144,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: item.gradient),
              ),
              child: Stack(
                children: [
                  // ===== IMAGE =====
                  Positioned(
                    right: 0,
                    top: 0,
                    bottom: 0,
                    width: MediaQuery.of(context).size.width * 0.5,
                    child: Opacity(
                      opacity: 0.5,
                      child: Image.network(
                        item.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  // ===== CONTENT =====
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.subtitle,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black87,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Text(
                            'Pakai Sekarang',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // ===== INDICATOR =====
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(banners.length, (i) {
            final active = i == current;
            return GestureDetector(
              onTap: () => setState(() => current = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: active ? 24 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color:
                      active ? Colors.green : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _BannerItem {
  final String title;
  final String subtitle;
  final List<Color> gradient;
  final String image;

  const _BannerItem({
    required this.title,
    required this.subtitle,
    required this.gradient,
    required this.image,
  });
}
