import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../components/common/bottom_nav.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Order> orders = [
    Order(
      serviceType: 'GoRide',
      status: OrderStatus.completed,
      pickup: 'Jl. Sudirman No. 123',
      destination: 'Mall Grand Indonesia',
      price: 25000,
      date: DateTime.now(),
    ),
    Order(
      serviceType: 'GoFood',
      status: OrderStatus.completed,
      restaurant: 'Warung Mak Dower',
      price: 75000,
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Order(
      serviceType: 'GoCar',
      status: OrderStatus.onTheWay,
      pickup: 'Kantor Pusat',
      destination: 'Rumah Kemang',
      price: 45000,
      date: DateTime.now(),
    ),
    Order(
      serviceType: 'GoSend',
      status: OrderStatus.completed,
      pickup: 'Toko Elektronik',
      destination: 'Jl. Gatot Subroto',
      price: 18000,
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Order(
      serviceType: 'GoFood',
      status: OrderStatus.confirmed,
      restaurant: 'Geprek Bensu',
      price: 45000,
      date: DateTime.now(),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final active = orders.where((o) => o.isActive).toList();
    final history = orders.where((o) => o.isHistory).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _Header(tabController: _tabController, activeCount: active.length),
                Expanded(
                  child: TabBarView(
                    controller: _tabController,
                    children: [
                      OrdersList(
                        orders: active,
                        emptyIcon: LucideIcons.package,
                        title: 'Belum ada pesanan aktif',
                        subtitle: 'Pesanan aktif akan muncul di sini',
                      ),
                      OrdersList(
                        orders: history,
                        emptyIcon: LucideIcons.checkCircle2,
                        title: 'Belum ada riwayat',
                        subtitle: 'Riwayat pesanan akan muncul di sini',
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNav(currentPage: 'Orders'),
            ),
          ],
        ),
      ),
    );
  }
}

/* ================= MODELS ================= */

enum OrderStatus { pending, confirmed, onTheWay, completed, cancelled }

class Order {
  final String serviceType;
  final OrderStatus status;
  final String? pickup;
  final String? destination;
  final String? restaurant;
  final int price;
  final DateTime date;

  Order({
    required this.serviceType,
    required this.status,
    this.pickup,
    this.destination,
    this.restaurant,
    required this.price,
    required this.date,
  });

  bool get isActive =>
      status == OrderStatus.pending ||
      status == OrderStatus.confirmed ||
      status == OrderStatus.onTheWay;

  bool get isHistory =>
      status == OrderStatus.completed || status == OrderStatus.cancelled;
}

/* ================= UI ================= */

class _Header extends StatelessWidget {
  final TabController tabController;
  final int activeCount;

  const _Header({
    required this.tabController,
    required this.activeCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Pesanan',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF3F4F6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: TabBar(
              controller: tabController,
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              tabs: [
                Tab(text: 'Aktif ($activeCount)'),
                const Tab(text: 'Riwayat'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OrdersList extends StatelessWidget {
  final List<Order> orders;
  final IconData emptyIcon;
  final String title;
  final String subtitle;

  const OrdersList({
    super.key,
    required this.orders,
    required this.emptyIcon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: const Color(0xFFF3F4F6),
              child: Icon(emptyIcon, size: 40, color: Colors.grey),
            ),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
      itemCount: orders.length,
      itemBuilder: (_, i) => OrderCard(order: orders[i]),
    );
  }
}

class OrderCard extends StatelessWidget {
  final Order order;
  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final color = serviceColor(order.serviceType);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(serviceIcon(order.serviceType), color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(order.serviceType,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  StatusChip(status: order.status),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                order.serviceType == 'GoFood'
                    ? order.restaurant!
                    : '${order.pickup} → ${order.destination}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(formatDate(order.date),
                      style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  Text('Rp ${order.price}',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ]),
          ),
          const Icon(LucideIcons.chevronRight, color: Colors.grey),
        ],
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  final OrderStatus status;
  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final data = statusData[status]!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: data.color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        data.label,
        style: TextStyle(
          fontSize: 12,
          color: data.color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

/* ================= HELPERS ================= */

class StatusInfo {
  final String label;
  final Color color;
  const StatusInfo(this.label, this.color);
}

const statusData = {
  OrderStatus.pending: StatusInfo('Menunggu', Colors.orange),
  OrderStatus.confirmed: StatusInfo('Dikonfirmasi', Colors.blue),
  OrderStatus.onTheWay: StatusInfo('Dalam Perjalanan', Colors.green),
  OrderStatus.completed: StatusInfo('Selesai', Colors.grey),
  OrderStatus.cancelled: StatusInfo('Dibatalkan', Colors.red),
};

IconData serviceIcon(String type) {
  switch (type) {
    case 'GoRide':
      return LucideIcons.bike;
    case 'GoCar':
      return LucideIcons.car;
    case 'GoFood':
      return LucideIcons.utensilsCrossed;
    case 'GoSend':
      return LucideIcons.package;
    default:
      return LucideIcons.package;
  }
}

Color serviceColor(String type) {
  switch (type) {
    case 'GoFood':
      return Colors.red;
    case 'GoCar':
      return Colors.blue;
    default:
      return Colors.green;
  }
}

String formatDate(DateTime d) =>
    '${d.day}/${d.month} ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
