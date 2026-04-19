import 'package:flutter/material.dart';
import 'package:bookingyard/core/theme/app_colors.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final items = const [
      _NavItem(Icons.home, 'Home'),
      _NavItem(Icons.search, 'Explore'),
      _NavItem(Icons.list_alt, 'Expenses'),
      _NavItem(Icons.local_offer_outlined, 'Deals'),
      _NavItem(Icons.person_outline, 'Profile'),
    ];


    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 2,
              offset: const Offset(0, -1),
            ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: SizedBox(
            height: 64,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final itemWidth = constraints.maxWidth / items.length;

                return Stack(
                  children: [

                    /// 🔵 Premium Sliding Indicator
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOutCubic,
                      left: currentIndex * itemWidth + (itemWidth / 2) - 23,
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryBlue.withValues(alpha: 0.12),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryBlue.withValues(alpha: 0.30),
                              blurRadius: 26,
                              spreadRadius: 1,
                              offset: const Offset(0, 0),
                            ),
                          ],
                        ),
                      ),
                    ),




                    /// Tabs Row (unchanged UI)
                    Row(
                      children: List.generate(items.length, (index) {
                        final selected = index == currentIndex;

                        return Expanded(
                          child: GestureDetector(
                            onTap: () => onTap(index),
                            behavior: HitTestBehavior.opaque,
                            child: AnimatedScale(
                              duration:
                              const Duration(milliseconds: 200),
                              curve: Curves.easeOut,
                              scale: selected ? 1.05 : 1,
                              child: Column(
                                mainAxisAlignment:
                                MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding:
                                    const EdgeInsets.all(10),
                                    child: Icon(
                                      items[index].icon,
                                      size: 22,
                                      color: selected
                                          ? AppColors.primaryBlue
                                          : (isDark
                                          ? Colors.white54
                                          : Colors.grey.shade600),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  AnimatedDefaultTextStyle(
                                    duration:
                                    const Duration(milliseconds: 200),
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: selected
                                          ? AppColors.primaryBlue
                                          : (isDark
                                          ? Colors.white54
                                          : Colors.grey.shade600),
                                    ),
                                    child: Text(items[index].label),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem(this.icon, this.label);
}
