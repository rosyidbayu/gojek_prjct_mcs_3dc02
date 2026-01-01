import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ServiceGrid extends StatelessWidget {
  const ServiceGrid({super.key});

  static final List<_ServiceItem> services = [
    _ServiceItem(
      name: 'GoRide',
      icon: LucideIcons.bike,
      color: Color(0xFF22C55E),
      route: '/booking',
      params: {'service': 'GoRide'},
    ),
    _ServiceItem(
      name: 'GoCar',
      icon: LucideIcons.car,
      color: Color(0xFF16A34A),
      route: '/booking',
      params: {'service': 'GoCar'},
    ),
    _ServiceItem(
      name: 'GoFood',
      icon: LucideIcons.utensilsCrossed,
      color: Color(0xFFEF4444),
      route: '/gofood',
    ),
    _ServiceItem(
      name: 'GoSend',
      icon: LucideIcons.package,
      color: Color(0xFFF59E0B),
      route: '/booking',
      params: {'service': 'GoSend'},
    ),
    _ServiceItem(
      name: 'GoMart',
      icon: LucideIcons.shoppingBag,
      color: Color(0xFF3B82F6),
      route: '/gomart',
    ),
    _ServiceItem(
      name: 'GoTagihan',
      icon: LucideIcons.smartphone,
      color: Color(0xFF8B5CF6),
      route: '/gotagihan',
    ),
    _ServiceItem(
      name: 'Promo',
      icon: LucideIcons.ticket,
      color: Color(0xFFF97316),
      route: '/promo',
    ),
    _ServiceItem(
      name: 'Lainnya',
      icon: LucideIcons.moreHorizontal,
      color: Color(0xFF6B7280),
      route: '/',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.9,
      ),
      itemCount: services.length,
      itemBuilder: (context, index) {
        final s = services[index];
        return _ServiceTile(
          item: s,
          onTap: () {
            if (s.params.isEmpty) {
              Navigator.pushNamed(context, s.route);
            } else {
              Navigator.pushNamed(
                context,
                s.route,
                arguments: s.params,
              );
            }
          },
        );
      },
    );
  }
}

class _ServiceTile extends StatelessWidget {
  final _ServiceItem item;
  final VoidCallback onTap;

  const _ServiceTile({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: item.color,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: item.color.withOpacity(0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Icon(
              item.icon,
              color: Colors.white,
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.name,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF374151), // gray-700
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ServiceItem {
  final String name;
  final IconData icon;
  final Color color;
  final String route;
  final Map<String, String> params;

  const _ServiceItem({
    required this.name,
    required this.icon,
    required this.color,
    required this.route,
    this.params = const {},
  });
}
