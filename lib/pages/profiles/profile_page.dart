import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../components/common/bottom_nav.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // ===== Dummy User =====
  final Map<String, dynamic> user = {
    'full_name': 'Rosyid Bayu',
    'email': 'rosyidbayu@email.com',
    'avatar': null,
  };

  final stats = {
    'rides': 156,
    'rating': 4.9,
    'points': 12500,
  };

  final menuItems = const [
    {
      'icon': LucideIcons.wallet,
      'label': 'GoPay',
      'desc': 'Kelola saldo & pembayaran',
      'bg': Color(0xFFDCFCE7),
      'color': Colors.green,
    },
    {
      'icon': LucideIcons.star,
      'label': 'GoClub',
      'desc': 'Lihat poin & rewards',
      'bg': Color(0xFFFEF9C3),
      'color': Colors.amber,
    },
    {
      'icon': LucideIcons.gift,
      'label': 'Voucher Saya',
      'desc': 'Lihat semua voucher',
      'bg': Color(0xFFF3E8FF),
      'color': Colors.purple,
    },
    {
      'icon': LucideIcons.creditCard,
      'label': 'Metode Pembayaran',
      'desc': 'Kelola kartu & rekening',
      'bg': Color(0xFFDBEAFE),
      'color': Colors.blue,
    },
  ];

  final settingsItems = const [
    {'icon': LucideIcons.bell, 'label': 'Notifikasi'},
    {'icon': LucideIcons.shield, 'label': 'Keamanan'},
    {'icon': LucideIcons.fileText, 'label': 'Syarat & Ketentuan'},
    {'icon': LucideIcons.helpCircle, 'label': 'Bantuan'},
  ];

  void handleLogout() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Berhasil keluar dari akun')),
    );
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
                children: [
                  // ================= HEADER =================
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF22C55E), Color(0xFF16A34A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: const [
                                      BoxShadow(
                                          blurRadius: 8,
                                          color: Colors.black26)
                                    ],
                                  ),
                                  child: const Icon(
                                    LucideIcons.user,
                                    size: 40,
                                    color: Colors.green,
                                  ),
                                ),
                                Positioned(
                                  bottom: 0,
                                  right: 0,
                                  child: Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle,
                                      boxShadow: const [
                                        BoxShadow(
                                            blurRadius: 4,
                                            color: Colors.black26)
                                      ],
                                    ),
                                    child: const Icon(
                                      LucideIcons.edit2,
                                      size: 14,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    user['full_name'],
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold),
                                  ),
                                  Text(
                                    user['email'],
                                    style: const TextStyle(
                                        color: Colors.white70),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(LucideIcons.star,
                                          size: 14,
                                          color: Colors.amber),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${stats['rating']} • ${stats['rides']} perjalanan',
                                        style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // ================= STATS =================
                        Row(
                          children: [
                            _StatCard(
                              value: stats['points'].toString(),
                              label: 'GoClub Points',
                            ),
                            _StatCard(
                              value: stats['rides'].toString(),
                              label: 'Total Rides',
                            ),
                            _StatCard(
                              value: stats['rating'].toString(),
                              label: 'Rating',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // ================= QUICK MENU =================
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                              blurRadius: 6, color: Colors.black12)
                        ],
                      ),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 2.6,
                        ),
                        itemCount: menuItems.length,
                        itemBuilder: (context, i) {
                          final item = menuItems[i];
                          return InkWell(
                            borderRadius: BorderRadius.circular(14),
                            onTap: () {},
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: item['bg'] as Color,
                                    borderRadius:
                                        BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    item['icon'] as IconData,
                                    color: item['color'] as Color,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment:
                                        MainAxisAlignment.center,
                                    children: [
                                      Text(item['label'] as String,
                                          style: const TextStyle(
                                              fontWeight:
                                                  FontWeight.w600,
                                              fontSize: 13)),
                                      Text(item['desc'] as String,
                                          maxLines: 1,
                                          overflow:
                                              TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontSize: 11,
                                              color: Colors.grey)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // ================= SETTINGS =================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Container(
                      margin: const EdgeInsets.only(top: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border:
                            Border.all(color: const Color(0xFFE5E7EB)),
                      ),
                      child: Column(
                        children: [
                          const Padding(
                            padding: EdgeInsets.all(16),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Pengaturan',
                                style: TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                          ...settingsItems.map((item) {
                            return ListTile(
                              leading: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF3F4F6),
                                  borderRadius:
                                      BorderRadius.circular(12),
                                ),
                                child: Icon(item['icon'] as IconData,
                                    color: Colors.grey),
                              ),
                              title: Text(item['label'] as String),
                              trailing: const Icon(
                                  LucideIcons.chevronRight,
                                  color: Colors.grey),
                              onTap: () {},
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ),

                  // ================= LOGOUT =================
                  Padding(
                    padding:
                        const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: OutlinedButton.icon(
                      onPressed: handleLogout,
                      icon: const Icon(LucideIcons.logOut,
                          color: Colors.red),
                      label: const Text('Keluar',
                          style: TextStyle(color: Colors.red)),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            vertical: 16),
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                  const Text(
                    'Versi Aplikasi 4.78.0',
                    style:
                        TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),

            // ================= BOTTOM NAV =================
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNav(currentPage: 'Profile'),
            ),
          ],
        ),
      ),
    );
  }
}


class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white24,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white70, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
