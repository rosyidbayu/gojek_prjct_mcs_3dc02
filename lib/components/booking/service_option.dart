import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ServiceOption extends StatelessWidget {
  final String serviceType;
  final Map<String, dynamic>? selected;
  final ValueChanged<Map<String, dynamic>> onSelect;

  const ServiceOption({
    super.key,
    required this.serviceType,
    required this.selected,
    required this.onSelect,
  });

  static final Map<String, _ServiceConfig> serviceDetails = {
    'GoRide': _ServiceConfig(
      icon: LucideIcons.bike,
      options: [
        {
          'name': 'GoRide',
          'desc': '1 penumpang',
          'price': 15000,
          'time': '5 min',
        },
        {
          'name': 'GoRide Hemat',
          'desc': 'Rute terpanjang',
          'price': 12000,
          'time': '8 min',
        },
      ],
    ),
    'GoCar': _ServiceConfig(
      icon: LucideIcons.car,
      options: [
        {
          'name': 'GoCar',
          'desc': '4 penumpang',
          'price': 35000,
          'time': '8 min',
        },
        {
          'name': 'GoCar L',
          'desc': '6 penumpang',
          'price': 45000,
          'time': '10 min',
        },
        {
          'name': 'GoCar Priority',
          'desc': 'Driver terbaik',
          'price': 50000,
          'time': '5 min',
        },
      ],
    ),
    'GoSend': _ServiceConfig(
      icon: LucideIcons.bike,
      options: [
        {
          'name': 'Instant',
          'desc': 'Sampai dalam 2 jam',
          'price': 18000,
          'time': '1-2 jam',
        },
        {
          'name': 'Same Day',
          'desc': 'Sampai hari ini',
          'price': 12000,
          'time': '6-8 jam',
        },
      ],
    ),
  };

  @override
  Widget build(BuildContext context) {
    final service =
        serviceDetails[serviceType] ?? serviceDetails['GoRide']!;
    final icon = service.icon;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            'Pilih Layanan',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF1F2937),
            ),
          ),
        ),
        const SizedBox(height: 8),
        ...List.generate(service.options.length, (index) {
          final option = service.options[index];
          final isSelected = selected?['name'] == option['name'];

          return AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            margin: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => onSelect(option),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFECFDF5)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFF22C55E)
                        : const Color(0xFFE5E7EB),
                    width: 2,
                  ),
                ),
                child: Row(
                  children: [
                    // ================= ICON =================
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF22C55E)
                            : const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        icon,
                        color:
                            isSelected ? Colors.white : Colors.grey,
                      ),
                    ),
                    const SizedBox(width: 12),

                    // ================= TEXT =================
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            option['name'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: Color(0xFF1F2937),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            option['desc'],
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // ================= PRICE =================
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Rp ${_format(option['price'])}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F2937),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          option['time'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _ServiceConfig {
  final IconData icon;
  final List<Map<String, dynamic>> options;

  const _ServiceConfig({
    required this.icon,
    required this.options,
  });
}

String _format(int value) {
  return value.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (m) => '.',
      );
}
