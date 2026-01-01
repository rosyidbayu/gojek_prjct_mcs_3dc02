import 'package:flutter/material.dart';

class CategoryFilter extends StatelessWidget {
  final String? selected;
  final ValueChanged<String?> onSelect;

  const CategoryFilter({
    super.key,
    required this.selected,
    required this.onSelect,
  });

  static const List<_Category> categories = [
    _Category(name: 'Semua', emoji: '🍽️'),
    _Category(name: 'Makanan', emoji: '🍜'),
    _Category(name: 'Minuman', emoji: '🧋'),
    _Category(name: 'Snack', emoji: '🍟'),
    _Category(name: 'Dessert', emoji: '🍰'),
    _Category(name: 'Fast Food', emoji: '🍔'),
    _Category(name: 'Indonesia', emoji: '🍛'),
    _Category(name: 'Western', emoji: '🍝'),
    _Category(name: 'Asian', emoji: '🍣'),
  ];

  bool _isActive(String name) {
    if (name == 'Semua' && selected == null) return true;
    return selected == name;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(bottom: 4),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = categories[index];
          final active = _isActive(cat.name);

          return AnimatedScale(
            scale: 1,
            duration: const Duration(milliseconds: 180),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () =>
                  onSelect(cat.name == 'Semua' ? null : cat.name),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color:
                      active ? Colors.green : const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: Colors.green.withOpacity(0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 6),
                          ),
                        ]
                      : [],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(cat.emoji, style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 6),
                    Text(
                      cat.name,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: active
                            ? Colors.white
                            : const Color(0xFF374151),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Category {
  final String name;
  final String emoji;

  const _Category({
    required this.name,
    required this.emoji,
  });
}
