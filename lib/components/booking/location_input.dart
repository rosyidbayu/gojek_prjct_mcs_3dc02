import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class LocationInput extends StatelessWidget {
  final String pickup;
  final String destination;
  final ValueChanged<String> onPickupChange;
  final ValueChanged<String> onDestinationChange;

  const LocationInput({
    super.key,
    required this.pickup,
    required this.destination,
    required this.onPickupChange,
    required this.onDestinationChange,
  });

  @override
  Widget build(BuildContext context) {
    final pickupController = TextEditingController(text: pickup);
    final destinationController = TextEditingController(text: destination);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB)),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ================= DOT INDICATOR =================
          Column(
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.withOpacity(0.25),
                      blurRadius: 0,
                      spreadRadius: 6,
                    ),
                  ],
                ),
              ),
              Container(
                width: 2,
                height: 48,
                margin: const EdgeInsets.symmetric(vertical: 6),
                color: const Color(0xFFE5E7EB),
              ),
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red.withOpacity(0.25),
                      blurRadius: 0,
                      spreadRadius: 6,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(width: 12),

          // ================= INPUTS =================
          Expanded(
            child: Column(
              children: [
                _InputField(
                  controller: pickupController,
                  hint: 'Lokasi penjemputan',
                  icon: LucideIcons.navigation,
                  iconColor: Colors.green,
                  onChanged: onPickupChange,
                ),
                const SizedBox(height: 12),
                _InputField(
                  controller: destinationController,
                  hint: 'Mau kemana?',
                  icon: LucideIcons.mapPin,
                  iconColor: Colors.grey,
                  onChanged: onDestinationChange,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _InputField extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final Color iconColor;
  final ValueChanged<String> onChanged;

  const _InputField({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.iconColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF9FAFB),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        suffixIcon: IconButton(
          icon: Icon(icon, size: 18, color: iconColor),
          onPressed: () {},
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Colors.green),
        ),
      ),
    );
  }
}
