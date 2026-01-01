import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../components/common/bottom_nav.dart';

class PromoPage extends StatefulWidget {
  const PromoPage({super.key});

  @override
  State<PromoPage> createState() => _PromoPageState();
}

class _PromoPageState extends State<PromoPage> {
  String activeFilter = 'All';
  String? copiedCode;

  // ===== Dummy Promos =====
  final List<Map<String, dynamic>> dummyPromos = [
    {
      'id': 1,
      'title': 'Diskon 50% GoFood',
      'description': 'Potongan hingga Rp30.000 untuk pesanan pertama',
      'code': 'MAKANENAK50',
      'service_type': 'GoFood',
      'valid_until': DateTime(2025, 2, 28),
      'min_transaction': 25000,
      'image':
          'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
    },
    {
      'id': 2,
      'title': 'GoRide Hemat',
      'description': 'Potongan Rp10.000 tanpa minimum',
      'code': 'JALAN10',
      'service_type': 'GoRide',
      'valid_until': DateTime(2025, 2, 15),
      'min_transaction': 0,
      'image':
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64',
    },
    {
      'id': 3,
      'title': 'Cashback GoPay 25%',
      'description': 'Cashback hingga Rp50.000',
      'code': 'GOPAY25',
      'service_type': 'All',
      'valid_until': DateTime(2025, 3, 1),
      'min_transaction': 50000,
      'image':
          'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d',
    },
    {
      'id': 4,
      'title': 'GoCar Priority',
      'description': 'Gratis upgrade ke GoCar Priority',
      'code': 'PRIORITY',
      'service_type': 'GoCar',
      'valid_until': DateTime(2025, 2, 20),
      'min_transaction': 100000,
      'image':
          'https://images.unsplash.com/photo-1449965408869-eaa3f722e40d',
    },
    {
      'id': 5,
      'title': 'GoMart Gratis Ongkir',
      'description': 'Gratis ongkir min. Rp75.000',
      'code': 'GRATISONGKIR',
      'service_type': 'GoMart',
      'valid_until': DateTime(2025, 2, 25),
      'min_transaction': 75000,
      'image':
          'https://images.unsplash.com/photo-1542838132-92c53300491e',
    },
  ];

  final serviceFilters = const [
    {'name': 'Semua', 'value': 'All', 'icon': LucideIcons.ticket},
    {'name': 'GoRide', 'value': 'GoRide', 'icon': LucideIcons.bike},
    {'name': 'GoCar', 'value': 'GoCar', 'icon': LucideIcons.car},
    {'name': 'GoFood', 'value': 'GoFood', 'icon': LucideIcons.utensilsCrossed},
    {'name': 'GoMart', 'value': 'GoMart', 'icon': LucideIcons.shoppingBag},
  ];

  List<Map<String, dynamic>> get filteredPromos => dummyPromos
      .where((p) =>
          activeFilter == 'All' ||
          p['service_type'] == activeFilter ||
          p['service_type'] == 'All')
      .toList();

  Future<void> copyCode(String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    setState(() => copiedCode = code);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Kode promo berhasil disalin!')),
    );
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => copiedCode = null);
  }

  List<Color> serviceGradient(String service) {
    switch (service) {
      case 'GoRide':
        return const [Color(0xFF4ADE80), Color(0xFF16A34A)];
      case 'GoCar':
        return const [Color(0xFF60A5FA), Color(0xFF2563EB)];
      case 'GoFood':
        return const [Color(0xFFF87171), Color(0xFFDC2626)];
      case 'GoMart':
        return const [Color(0xFFC084FC), Color(0xFF7C3AED)];
      default:
        return const [Color(0xFF9CA3AF), Color(0xFF4B5563)];
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Promo Untukmu',
                            style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text('Temukan penawaran terbaik',
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),

                  // ================= FILTERS =================
                  SizedBox(
                    height: 56,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, i) {
                        final f = serviceFilters[i];
                        final active = activeFilter == f['value'];
                        return ElevatedButton.icon(
                          onPressed: () =>
                              setState(() => activeFilter = f['value'] as String),
                          icon: Icon(f['icon'] as IconData, size: 16),
                          label: Text(f['name'] as String),
                          style: ElevatedButton.styleFrom(
                            elevation: active ? 3 : 0,
                            backgroundColor:
                                active ? Colors.green : const Color(0xFFF3F4F6),
                            foregroundColor:
                                active ? Colors.white : Colors.black87,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24)),
                          ),
                        );
                      },
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemCount: serviceFilters.length,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // ================= PROMO LIST =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: filteredPromos.map((promo) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: const [
                              BoxShadow(
                                  color: Colors.black12, blurRadius: 4)
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Image / Gradient
                              Container(
                                height: 120,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                      colors:
                                          serviceGradient(promo['service_type'])),
                                  borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(20)),
                                ),
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Opacity(
                                      opacity: 0.25,
                                      child: Image.network(
                                        promo['image'],
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: Colors.white24,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(LucideIcons.ticket,
                                                    size: 12,
                                                    color: Colors.white),
                                                const SizedBox(width: 4),
                                                Text(
                                                  promo['service_type'] == 'All'
                                                      ? 'Semua Layanan'
                                                      : promo['service_type'],
                                                  style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            promo['title'],
                                            style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Details
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(promo['description'],
                                        style: const TextStyle(
                                            color: Colors.black54)),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        const Icon(LucideIcons.clock,
                                            size: 14, color: Colors.grey),
                                        const SizedBox(width: 6),
                                        Text(
                                          'Berlaku s/d ${_fmtDate(promo['valid_until'])}',
                                          style: const TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey),
                                        ),
                                        if (promo['min_transaction'] > 0) ...[
                                          const SizedBox(width: 12),
                                          Text(
                                            'Min. Rp ${promo['min_transaction']}',
                                            style: const TextStyle(
                                                fontSize: 12,
                                                color: Colors.grey),
                                          ),
                                        ]
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 12, vertical: 10),
                                            decoration: BoxDecoration(
                                              color:
                                                  const Color(0xFFF3F4F6),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                  color:
                                                      const Color(0xFFE5E7EB),
                                                  style: BorderStyle.solid),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                const Text('Kode Promo',
                                                    style: TextStyle(
                                                        fontSize: 12,
                                                        color: Colors.grey)),
                                                Text(
                                                  promo['code'],
                                                  style: const TextStyle(
                                                      fontFamily: 'monospace',
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        ElevatedButton(
                                          onPressed: () =>
                                              copyCode(promo['code']),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                copiedCode == promo['code']
                                                    ? Colors.green.shade100
                                                    : Colors.green,
                                            foregroundColor:
                                                copiedCode == promo['code']
                                                    ? Colors.green
                                                    : Colors.white,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 14),
                                          ),
                                          child: Icon(
                                            copiedCode == promo['code']
                                                ? LucideIcons.checkCircle
                                                : LucideIcons.copy,
                                            size: 18,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),

            // ================= BOTTOM NAV =================
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNav(currentPage: 'Promo'),
            ),
          ],
        ),
      ),
    );
  }
}

String _fmtDate(DateTime d) =>
    '${d.day}/${d.month}/${d.year}';
