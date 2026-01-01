import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class GoTagihanPage extends StatelessWidget {
  const GoTagihanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        title: const Text(
          'GoTagihan',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Bayar Tagihan',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 16),

            _TagihanTile(
              type: 'PLN',
              title: 'Listrik PLN',
              subtitle: 'Token & Pascabayar',
              icon: LucideIcons.zap,
              color: Colors.orange,
            ),
            _TagihanTile(
              type: 'BPJS',
              title: 'BPJS Kesehatan',
              subtitle: 'Bayar iuran bulanan',
              icon: LucideIcons.heartPulse,
              color: Colors.blue,
            ),
            _TagihanTile(
              type: 'Pulsa',
              title: 'Pulsa',
              subtitle: 'Isi ulang pulsa',
              icon: LucideIcons.smartphone,
              color: Colors.green,
            ),
            _TagihanTile(
              type: 'Paket Data',
              title: 'Paket Data',
              subtitle: 'Internet & kuota',
              icon: LucideIcons.wifi,
              color: Colors.purple,
            ),
          ],
        ),
      ),
    );
  }
}

/* ============================================================
   ===================== TAGIHAN TILE =========================
   ============================================================ */

class _TagihanTile extends StatelessWidget {
  final String type;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _TagihanTile({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => _TagihanFormPage(type: type),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 4),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}

/* ============================================================
   ===================== FORM TAGIHAN ==========================
   ============================================================ */

class _TagihanFormPage extends StatelessWidget {
  final String type;
  const _TagihanFormPage({required this.type});

  @override
  Widget build(BuildContext context) {
    final isPulsa = type == 'Pulsa' || type == 'Paket Data';

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        title: Text(type),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: isPulsa ? 'Nomor HP' : 'ID Pelanggan',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Nominal',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$type berhasil diproses'),
                    ),
                  );
                },
                child: const Text(
                  'Bayar Sekarang',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
