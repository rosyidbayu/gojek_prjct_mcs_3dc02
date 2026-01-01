import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class GoMartPage extends StatelessWidget {
  const GoMartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'GoMart',
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ===== SEARCH =====
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari kebutuhan harian',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ===== CATEGORIES =====
            SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _CategoryChip('Semua'),
                  _CategoryChip('Sembako'),
                  _CategoryChip('Minuman'),
                  _CategoryChip('Snack'),
                  _CategoryChip('Frozen'),
                  _CategoryChip('Rumah Tangga'),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ===== PRODUCTS =====
            const Text(
              'Produk Populer',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: GridView.builder(
                itemCount: _products.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final p = _products[index];
                  return _ProductCard(product: p);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ============================================================
   ======================= DATA ===============================
   ============================================================ */

final List<Map<String, dynamic>> _products = [
  {
    'name': 'Beras Ramos 5kg',
    'price': 68000,
    'icon': LucideIcons.package,
  },
  {
    'name': 'Minyak Goreng 2L',
    'price': 32000,
    'icon': LucideIcons.droplet,
  },
  {
    'name': 'Telur Ayam 1kg',
    'price': 28000,
    'icon': LucideIcons.egg,
  },
  {
    'name': 'Indomie Goreng',
    'price': 3500,
    'icon': LucideIcons.utensils,
  },
  {
    'name': 'Susu UHT 1L',
    'price': 18000,
    'icon': LucideIcons.milk,
  },
  {
    'name': 'Air Mineral 1.5L',
    'price': 7000,
    'icon': LucideIcons.droplets,
  },
];

/* ============================================================
   ======================= WIDGET =============================
   ============================================================ */

class _CategoryChip extends StatelessWidget {
  final String label;
  const _CategoryChip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 13),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4),
        ],
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Icon(
                product['icon'],
                size: 48,
                color: Colors.green,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product['name'],
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Rp ${product['price']}',
            style: const TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            height: 36,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Ditambahkan ke keranjang'),
                  ),
                );
              },
              child: const Text(
                'Tambah',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
