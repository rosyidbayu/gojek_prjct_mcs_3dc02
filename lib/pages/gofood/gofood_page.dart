import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../components/common/bottom_nav.dart';
import '../../components/food/restaurant_card.dart';
import '../../components/food/category_filter.dart';

class GoFoodPage extends StatefulWidget {
  const GoFoodPage({super.key});

  @override
  State<GoFoodPage> createState() => _GoFoodPageState();
}

class _GoFoodPageState extends State<GoFoodPage> {
  String searchQuery = '';
  String? selectedCategory;

  // ===== Dummy Data =====
  final List<Map<String, dynamic>> dummyRestaurants = [
    {
      'id': 1,
      'name': 'Warung Mak Dower',
      'category': 'Indonesia',
      'rating': 4.8,
      'distance': '0.8 km',
      'delivery_time': '15-20 min',
      'is_promo': true,
      'promo_text': 'Diskon 50%',
      'image':
          'https://images.unsplash.com/photo-1555939594-58d7cb561ad1',
    },
    {
      'id': 2,
      'name': 'Kopi Kenangan',
      'category': 'Minuman',
      'rating': 4.6,
      'distance': '1.2 km',
      'delivery_time': '10-15 min',
      'image':
          'https://images.unsplash.com/photo-1509042239860-f550ce710b93',
    },
    {
      'id': 3,
      'name': 'Geprek Bensu',
      'category': 'Fast Food',
      'rating': 4.5,
      'distance': '1.5 km',
      'delivery_time': '20-25 min',
      'is_promo': true,
      'promo_text': 'Gratis Ongkir',
      'image':
          'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec',
    },
    {
      'id': 4,
      'name': 'Sushi Tei',
      'category': 'Asian',
      'rating': 4.7,
      'distance': '2.0 km',
      'delivery_time': '25-30 min',
      'image':
          'https://images.unsplash.com/photo-1579584425555-c3ce17fd4351',
    },
    {
      'id': 5,
      'name': 'Pizza Hut',
      'category': 'Western',
      'rating': 4.4,
      'distance': '1.8 km',
      'delivery_time': '30-35 min',
      'is_promo': true,
      'promo_text': '30% OFF',
      'image':
          'https://images.unsplash.com/photo-1565299624946-b28f40a0ae38',
    },
    {
      'id': 6,
      'name': 'Martabak Boss',
      'category': 'Snack',
      'rating': 4.9,
      'distance': '0.5 km',
      'delivery_time': '15-20 min',
      'image':
          'https://images.unsplash.com/photo-1565958011703-44f9829ba187',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredRestaurants = dummyRestaurants.where((r) {
      final matchSearch = searchQuery.isEmpty ||
          r['name']
              .toString()
              .toLowerCase()
              .contains(searchQuery.toLowerCase());

      final matchCategory =
          selectedCategory == null || r['category'] == selectedCategory;

      return matchSearch && matchCategory;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 96),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ================= HEADER =================
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Icon(LucideIcons.mapPin,
                                size: 16, color: Colors.green),
                            SizedBox(width: 6),
                            Text('Kirim ke',
                                style: TextStyle(color: Colors.grey)),
                            SizedBox(width: 4),
                            Text('Rumah',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // ===== Search + Filter =====
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                onChanged: (v) =>
                                    setState(() => searchQuery = v),
                                decoration: InputDecoration(
                                  hintText:
                                      'Cari makanan atau restoran',
                                  prefixIcon:
                                      const Icon(Icons.search),
                                  filled: true,
                                  fillColor:
                                      const Color(0xFFF3F4F6),
                                  border: OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.circular(14),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color:
                                    const Color(0xFFF3F4F6),
                                borderRadius:
                                    BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                  LucideIcons.slidersHorizontal),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        // ===== Category Filter =====
                        CategoryFilter(
                          selected: selectedCategory,
                          onSelect: (value) {
                            setState(() => selectedCategory = value);
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ================= PROMO SCROLL =================
                  SizedBox(
                    height: 90,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding:
                          const EdgeInsets.symmetric(horizontal: 16),
                      children: const [
                        _PromoCard(
                          title: 'Gratis Ongkir',
                          subtitle: 'Min. Rp25.000',
                          colors: [
                            Color(0xFF4ADE80),
                            Color(0xFF16A34A)
                          ],
                        ),
                        _PromoCard(
                          title: 'Diskon 50%',
                          subtitle: 'Resto Pilihan',
                          colors: [
                            Color(0xFFF87171),
                            Color(0xFFDC2626)
                          ],
                        ),
                        _PromoCard(
                          title: 'Extra Cashback',
                          subtitle: 'Bayar GoPay',
                          colors: [
                            Color(0xFF60A5FA),
                            Color(0xFF2563EB)
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ================= RESTO LIST =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'Restoran di Sekitarmu',
                              style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                              'Lihat Semua',
                              style: TextStyle(
                                  color: Colors.green,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),

                        ListView.builder(
                          shrinkWrap: true,
                          physics:
                              const NeverScrollableScrollPhysics(),
                          itemCount:
                              filteredRestaurants.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding:
                                  const EdgeInsets.only(bottom: 16),
                              child: RestaurantCard(
                                restaurant:
                                    filteredRestaurants[index],
                                index: index,
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ================= BOTTOM NAV =================
            const Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: BottomNav(currentPage: 'GoFood'),
            ),
          ],
        ),
      ),
    );
  }
}


class _PromoCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Color> colors;

  const _PromoCard({
    required this.title,
    required this.subtitle,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(subtitle,
              style: const TextStyle(
                  color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}
