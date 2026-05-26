import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bookingyard/core/widgets/app_header.dart';
import 'package:bookingyard/core/theme/app_colors.dart';
import '../providers/explore_provider.dart';
import '../providers/explore_focus_provider.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

const List<String> _exploreCategories = [
  'Home Services',
  'Cabs',
  'Events',
  'Hotels',
  'Rentals',
  'Professionals',
];

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  final FocusNode _searchFocusNode = FocusNode();
  late final ScrollController _categoryScrollController;
  late final ScrollController _mainScrollController;

  @override
  void dispose() {
    _searchFocusNode.dispose();
    _categoryScrollController.dispose();
    _mainScrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();

    // 1️⃣ INIT controllers FIRST
    _categoryScrollController = ScrollController();
    _mainScrollController = ScrollController();

    // 2️⃣ Search focus listener
    ref.listenManual<bool>(
      exploreSearchFocusProvider,
          (prev, next) {
        if (next == true) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            _searchFocusNode.requestFocus();
          });
          ref.read(exploreSearchFocusProvider.notifier).state = false;
        }
      },
    );

    // 3️⃣ Category auto-scroll listener
    ref.listenManual<String>(
      exploreCategoryProvider,
          (prev, next) {
        _scrollToSelectedCategory(next);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(exploreItemsProvider);
    final selected = ref.watch(exploreCategoryProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: isDark ? const Color(0xFF050B14) : null,
      child: CustomScrollView(
        controller: _mainScrollController,
        slivers: [
          const AppHeader(),

          // 🔍 Search Bar
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: _searchBar(ref, isDark, _searchFocusNode),
            ),
          ),

          // 🟦 Category Tabs
          SliverToBoxAdapter(
            child: _categoryTabs(ref, selected, isDark),
          ),

          const SliverPadding(padding: EdgeInsets.only(top: 16)),

          // 🟦 Grid Section
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final item = items[index];
                  return _gridCard(item, isDark);
                },
                childCount: items.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.9,
              ),
            ),
          ),
        ],
      ),
    );
  }


  void _scrollToSelectedCategory(String category) {
    final index = _exploreCategories.indexOf(category);
    if (index == -1) return;

    // We use the same width as before for consistency
    const double approxTabWidth = 120;
    final double screenWidth = MediaQuery.of(context).size.width;

    // Calculate the offset to bring the item to the center
    double targetOffset = (index * approxTabWidth) - (screenWidth / 2) + (approxTabWidth / 2);

    // Clamp the value so we don't scroll into empty space at the start or end
    final maxScroll = _categoryScrollController.position.maxScrollExtent;
    targetOffset = targetOffset.clamp(0.0, maxScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_categoryScrollController.hasClients) return;

      _categoryScrollController.animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOutCubic, // Smoother curve for centering
      );
    });
  }



  // ================= UI PARTS =================

  Widget _searchBar(
      WidgetRef ref,
      bool isDark,
      FocusNode focusNode,
      ) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0B1220) : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(30),
            ),
            child: TextField(
              focusNode: focusNode,
              onChanged: (v) =>
              ref.read(exploreSearchProvider.notifier).state = v,
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Search services...',
                hintStyle: TextStyle(
                  color: isDark ? Colors.white54 : Colors.grey,
                ),
                icon: Icon(
                  Icons.search,
                  color: AppColors.primaryBlue,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        CircleAvatar(
          radius: 24,
          backgroundColor:
          isDark ? const Color(0xFF0B1220) : Colors.blue.shade50,
          child: Icon(
            Icons.tune,
            color: isDark ? Colors.white : AppColors.primaryBlue,
          ),
        )
      ],
    );
  }

  Widget _categoryTabs(WidgetRef ref, String selected, bool isDark) {
    final tabs = _exploreCategories;

    return SizedBox(
      height: 42,
      child: ListView.separated(
        controller: _categoryScrollController,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, i) {
          final tab = tabs[i];
          final isActive = tab == selected;

          return GestureDetector(
            onTap: () =>
            ref.read(exploreCategoryProvider.notifier).state = tab,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding:
              const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
              decoration: BoxDecoration(
                color: isActive
                    ? AppColors.primaryBlue
                    : (isDark
                    ? const Color(0xFF0B1220)
                    : Colors.grey.shade200),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Text(
                tab,
                style: TextStyle(
                  color: isActive
                      ? Colors.white
                      : (isDark ? Colors.white70 : Colors.black),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: tabs.length,
      ),
    );
  }

  Widget _gridCard(dynamic item, bool isDark) {
    return Container(
      // 🛡️ Added padding to prevent content from touching card edges
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF111827) : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.09),
            offset: const Offset(0, 2),
            // blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center, // 🎯 Centers children horizontally
        children: [
          // 🖼️ ICON SECTION
          Image.asset(
            item.icon,
            height: 42,
            width: 42,
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) {
              return Icon(
                Icons.image_not_supported,
                size: 40,
                color: isDark ? Colors.white24 : Colors.grey,
              );
            },
          ),

          const SizedBox(height: 8), // 📏 Increased spacing slightly for better breathability

          // 🏷️ TEXT SECTION
          Text(
            item.title,
            textAlign: TextAlign.center, // 🔑 CRITICAL: Centers multi-line text
            maxLines: 2,                 // 🛡️ Prevents card from growing too long
            overflow: TextOverflow.ellipsis, // 🛡️ Adds '...' if text is extremely long
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 13,              // 📱 Standard mobile size
              height: 1.2,               // 📏 Improves readability for multi-line text
              color: isDark ? Colors.white : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}