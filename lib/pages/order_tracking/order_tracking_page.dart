import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../components/common/header.dart';

class OrderTrackingPage extends StatefulWidget {
  const OrderTrackingPage({super.key});

  @override
  State<OrderTrackingPage> createState() => _OrderTrackingPageState();
}

class _OrderTrackingPageState extends State<OrderTrackingPage> {
  // ===== Dummy Order =====
  final Map<String, dynamic> currentOrder = {
    'service_type': 'GoRide',
    'status': 'on_the_way',
    'driver_name': 'Budi Santoso',
    'vehicle_number': 'B 1234 ABC',
    'pickup_location': 'Jl. Sudirman No. 123',
    'destination': 'Mall Grand Indonesia',
    'total_price': 25000,
  };

  double driverLocation = 0.0;
  Timer? timer;

  final Map<String, String> statusMessages = {
    'confirmed': 'Driver sedang menuju lokasi penjemputan',
    'on_the_way': 'Driver sedang dalam perjalanan',
    'completed': 'Perjalanan selesai',
  };

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        driverLocation = (driverLocation + 0.1).clamp(0, 1);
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
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      body: Stack(
        children: [
          // ================= MAP AREA =================
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.6,
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFDCFCE7),
                        Color(0xFFF3F4F6)
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),

                const Header(showBack: true, transparent: true),

                // ===== Route Line =====
                CustomPaint(
                  size: Size.infinite,
                  painter: _RoutePainter(),
                ),

                // ===== Pickup Point =====
                const Positioned(
                  bottom: 80,
                  left: 60,
                  child: _MapDot(color: Colors.green),
                ),

                // ===== Destination Point =====
                const Positioned(
                  top: 80,
                  right: 60,
                  child: _MapDot(color: Colors.red),
                ),

                // ===== Driver Position =====
                Positioned(
                  left: 60 + driverLocation * 220,
                  top: 360 - driverLocation * 220,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                            color: Colors.black26, blurRadius: 6)
                      ],
                    ),
                    child: const Icon(
                      LucideIcons.navigation,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ================= BOTTOM SHEET =================
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 20,
                    color: Colors.black26,
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 48,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // ===== STATUS =====
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: Colors.green[100],
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Center(
                          child: Icon(Icons.circle,
                              size: 10, color: Colors.green),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              statusMessages[
                                      currentOrder['status']] ??
                                  '',
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600),
                            ),
                            const Text(
                              'Estimasi tiba 5 menit',
                              style: TextStyle(
                                  color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ===== DRIVER INFO =====
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF9FAFB),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF4ADE80),
                                Color(0xFF16A34A)
                              ],
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              currentOrder['driver_name'][0],
                              style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Text(
                                currentOrder['driver_name'],
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600),
                              ),
                              Row(
                                children: [
                                  const Icon(LucideIcons.star,
                                      size: 14,
                                      color: Colors.amber),
                                  const SizedBox(width: 4),
                                  const Text('4.9',
                                      style: TextStyle(
                                          fontSize: 12)),
                                  const SizedBox(width: 6),
                                  const Text('•',
                                      style: TextStyle(
                                          color: Colors.grey)),
                                  const SizedBox(width: 6),
                                  Text(
                                    currentOrder['vehicle_number'],
                                    style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: const [
                            _ActionButton(icon: LucideIcons.phone),
                            SizedBox(width: 8),
                            _ActionButton(
                                icon: LucideIcons.messageCircle),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ===== TRIP DETAILS =====
                  _TripPoint(
                    color: Colors.green,
                    title: 'Jemput',
                    value: currentOrder['pickup_location'],
                  ),
                  _TripPoint(
                    color: Colors.red,
                    title: 'Tujuan',
                    value: currentOrder['destination'],
                  ),

                  const SizedBox(height: 16),

                  // ===== PRICE =====
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: const [
                          Icon(LucideIcons.shield,
                              color: Colors.green, size: 18),
                          SizedBox(width: 6),
                          Text(
                            'Perjalanan diasuransikan',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                      Text(
                        'Rp ${currentOrder['total_price']}',
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}



class _MapDot extends StatelessWidget {
  final Color color;
  const _MapDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.4), blurRadius: 10)
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  const _ActionButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: Colors.green[100],
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.green),
    );
  }
}

class _TripPoint extends StatelessWidget {
  final Color color;
  final String title;
  final String value;

  const _TripPoint({
    required this.color,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 10,
            height: 10,
            margin: const EdgeInsets.only(top: 4),
            decoration:
                BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 12, color: Colors.grey)),
                Text(value,
                    style: const TextStyle(
                        fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF22C55E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final path = Path()
      ..moveTo(60, size.height - 80)
      ..quadraticBezierTo(
          size.width / 2, size.height / 2, size.width - 60, 80);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
