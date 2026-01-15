import 'package:flutter/material.dart';

class PaginationDots extends StatelessWidget {
  final int count;
  final int currentIndex;

  const PaginationDots({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (index) {
        final bool isActive = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 8,
          width: isActive ? 32 : 8,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFFec4913) : Colors.white.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(9999),
            boxShadow: isActive
                ? [
                    BoxShadow(
                      color: const Color(0xFFec4913).withValues(alpha: 0.5),
                      blurRadius: 10,
                    )
                  ]
                : [],
          ),
        );
      }),
    );
  }
}
