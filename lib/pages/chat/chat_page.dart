import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../components/common/bottom_nav.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  static final List<Map<String, dynamic>> dummyChats = [
    {
      'name': 'Driver GoRide - Cid',
      'lastMessage': 'Saya sudah di depan ya',
      'time': '10:45',
      'unread': 2,
      'avatar': LucideIcons.bike,
    },
    {
      'name': 'GoFood - Warung Mak Dower',
      'lastMessage': 'Pesanan sedang diproses',
      'time': '09:30',
      'unread': 0,
      'avatar': LucideIcons.utensilsCrossed,
    },
    {
      'name': 'GoSend - Putra',
      'lastMessage': 'Paket sudah sampai',
      'time': 'Kemarin',
      'unread': 0,
      'avatar': LucideIcons.package,
    },
    {
      'name': 'Customer Service',
      'lastMessage': 'Ada yang bisa kami bantu?',
      'time': '2 hari lalu',
      'unread': 1,
      'avatar': LucideIcons.headphones,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // ================= HEADER =================
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
                  color: Colors.white,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Chat',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Stack(
                        children: [
                          const Icon(
                            LucideIcons.bell,
                            size: 24,
                            color: Colors.black54,
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),

                const Divider(height: 1),

                // ================= CHAT LIST =================
                Expanded(
                  child: ListView.builder(
                    padding:
                        const EdgeInsets.fromLTRB(16, 12, 16, 100),
                    itemCount: dummyChats.length,
                    itemBuilder: (context, index) {
                      final chat = dummyChats[index];
                      return _ChatTile(chat: chat);
                    },
                  ),
                ),
              ],
            ),

            // ================= BOTTOM NAV =================
            const Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNav(currentPage: 'Chat'),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatTile extends StatelessWidget {
  final Map<String, dynamic> chat;

  const _ChatTile({required this.chat});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Row(
        children: [
          // ================= AVATAR =================
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFF22C55E).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              chat['avatar'],
              color: const Color(0xFF22C55E),
            ),
          ),
          const SizedBox(width: 12),

          // ================= CHAT INFO =================
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  chat['name'],
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  chat['lastMessage'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),

          // ================= TIME & BADGE =================
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                chat['time'],
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 6),
              if (chat['unread'] > 0)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    chat['unread'].toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
