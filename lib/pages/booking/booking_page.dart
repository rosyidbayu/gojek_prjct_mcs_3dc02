import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../components/common/header.dart';
import '../../components/booking/location_input.dart';
import '../../components/booking/service_option.dart';

class BookingPage extends StatefulWidget {
  final String serviceType;

  const BookingPage({
    super.key,
    this.serviceType = 'GoRide',
  });

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  String pickup = 'Lokasi saya saat ini';
  String destination = '';
  Map<String, dynamic>? selectedOption;
  String paymentMethod = 'GoPay';
  bool isSearching = false;

  Future<void> handleBooking() async {
    if (destination.isEmpty || selectedOption == null) return;

    setState(() => isSearching = true);

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    setState(() => isSearching = false);

    Navigator.pushNamed(context, '/order-tracking');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Stack(
        children: [
          Column(
            children: [
              Header(title: widget.serviceType, showBack: true),

              // ================= MAP PLACEHOLDER =================
              Container(
                height: 220,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFDCFCE7), Color(0xFFF0FDF4)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                          boxShadow: const [
                            BoxShadow(
                              blurRadius: 12,
                              color: Colors.black12,
                            )
                          ],
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.circle,
                            size: 12,
                            color: Colors.green,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Lokasi Anda',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ================= LOCATION INPUT =================
                      LocationInput(
                        pickup: pickup,
                        destination: destination,
                        onPickupChange: (v) => setState(() => pickup = v),
                        onDestinationChange: (v) =>
                            setState(() => destination = v),
                      ),

                      const SizedBox(height: 24),

                      // ================= SERVICE OPTION =================
                      ServiceOption(
                        serviceType: widget.serviceType,
                        selected: selectedOption,
                        onSelect: (option) =>
                            setState(() => selectedOption = option),
                      ),

                      const SizedBox(height: 24),

                      // ================= PAYMENT =================
                      const Text(
                        'Pembayaran',
                        style: TextStyle(
                            fontWeight: FontWeight.w600, fontSize: 16),
                      ),
                      const SizedBox(height: 12),

                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                                color: Colors.black12, blurRadius: 6)
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color(0xFF22C55E),
                                    Color(0xFF16A34A)
                                  ],
                                ),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(LucideIcons.wallet,
                                  color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(paymentMethod,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600)),
                                  const Text(
                                    'Saldo: Rp 250.000',
                                    style: TextStyle(
                                        fontSize: 12, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(LucideIcons.chevronRight,
                                color: Colors.grey),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ================= FEATURES =================
                      Row(
                        children: const [
                          Expanded(
                            child: Row(
                              children: [
                                Icon(LucideIcons.shield,
                                    size: 16, color: Colors.green),
                                SizedBox(width: 6),
                                Text('Asuransi perjalanan',
                                    style:
                                        TextStyle(color: Colors.grey)),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                Icon(LucideIcons.clock,
                                    size: 16, color: Colors.green),
                                SizedBox(width: 6),
                                Text('Estimasi akurat',
                                    style:
                                        TextStyle(color: Colors.grey)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // ================= BOTTOM CTA =================
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.black12)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Total Estimasi',
                          style: TextStyle(color: Colors.grey)),
                      Text(
                        selectedOption != null
                            ? 'Rp ${selectedOption!['price']}'
                            : '-',
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: (!isSearching &&
                            destination.isNotEmpty &&
                            selectedOption != null)
                        ? handleBooking
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: isSearching
                        ? Row(
                            children: const [
                              SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(width: 12),
                              Text('Mencari Driver...')
                            ],
                          )
                        : const Text(
                            'Pesan Sekarang',
                            style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600),
                          ),
                  ),
                ],
              ),
            ),
          ),

          // ================= SEARCHING OVERLAY =================
          if (isSearching)
            Container(
              color: Colors.black54,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      SizedBox(
                        width: 64,
                        height: 64,
                        child: CircularProgressIndicator(
                          strokeWidth: 4,
                          color: Colors.green,
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Mencari Driver',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 6),
                      Text('Mohon tunggu sebentar...',
                          style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
