import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class QuickDestination extends StatelessWidget {
  const QuickDestination({super.key});

  static final List<_Place> recentPlaces = [
    _Place(
      name: 'Kantor',
      address: 'Jl. Sudirman No. 123',
      emoji: '🏢',
    ),
    _Place(
      name: 'Rumah',
      address: 'Jl. Kemang Raya No. 45',
      emoji: '🏠',
    ),
    _Place(
      name: 'Mall Grand Indonesia',
      address: 'Jl. MH Thamrin',
      emoji: '🛒',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.pushNamed(
          context,
          '/booking',
          arguments: {'service': 'GoRide'},
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFFE5E7EB)),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 4,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            // ================= SEARCH PROMPT =================
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCFCE7),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    LucideIcons.search,
                    color: Color(0xFF16A34A),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Mau kemana hari ini?',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),
            const Divider(height: 1),

            // ================= RECENT PLACES =================
            const SizedBox(height: 8),
            Column(
              children: recentPlaces.map((p) {
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 8, horizontal: 4),
                    child: Row(
                      children: [
                        Text(
                          p.emoji,
                          style: const TextStyle(fontSize: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.name,
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                p.address,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          LucideIcons.clock,
                          size: 16,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _Place {
  final String name;
  final String address;
  final String emoji;

  const _Place({
    required this.name,
    required this.address,
    required this.emoji,
  });
}
