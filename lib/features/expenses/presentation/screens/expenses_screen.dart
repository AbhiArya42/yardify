import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bookingyard/core/widgets/app_header.dart';
import 'package:bookingyard/core/theme/app_colors.dart';
import '../providers/group_provider.dart';
import '../../data/models/group_model.dart';
import 'group_details_screen.dart';


class ExpensesScreen extends ConsumerStatefulWidget {
  const ExpensesScreen({super.key});

  @override
  ConsumerState<ExpensesScreen> createState() =>
      _ExpensesScreenState();
}

class _ExpensesScreenState extends ConsumerState<ExpensesScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(groupProvider.notifier).loadGroups();
    });
  }

  @override
  Widget build(BuildContext context) {
    final groups = ref.watch(groupProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;



    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            const AppHeader(),

            SliverToBoxAdapter(
              child: _ExpensesHeroSection(
                onCreateTap: () => _showCreateGroupDialog(context, ref),
              ),
            ),


            /// ===== ACTIVE GROUPS CARD =====
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: _ActiveGroupsSection(),
              ),
            ),


            /// ===== YOUR WORKSPACES HEADER =====
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 70, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    /// Title
                    Text(
                      'Your Workspaces',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),

                    /// Count Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${groups.length} Total',
                        style: const TextStyle(
                          color: AppColors.primaryBlue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),


            /// ===== GROUP LIST =====
            if (groups.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _EmptyState(isDark: isDark),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                        (context, index) {
                      final group = groups[index];
                      return _GroupCard(group: group);
                    },
                    childCount: groups.length,
                  ),
                ),
              ),

            const SliverToBoxAdapter(
              child: SizedBox(height: 40),
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////
/// ================= EMPTY STATE =================
//////////////////////////////////////////////////////////////////

class _EmptyState extends StatelessWidget {
  final bool isDark;

  const _EmptyState({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 36,
            backgroundColor: isDark
                ? Colors.white.withValues(alpha: 0.05)
                : Colors.grey.shade200,
            child: Icon(
              Icons.account_balance_wallet_outlined,
              size: 32,
              color: isDark ? Colors.white54 : Colors.grey,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'No Groups Yet',
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Create your first expense group',
            style: TextStyle(
              color: isDark ? Colors.white54 : Colors.grey,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////
/// ================= GROUP CARD =================
//////////////////////////////////////////////////////////////////

class _GroupCard extends ConsumerWidget {
  final GroupModel group;

  const _GroupCard({required this.group});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // Logic: Determine if user is admin based on group data
    final isAdmin = group.adminId == 'You';

    return GestureDetector(
      onTap: () async{
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => GroupDetailsScreen(
              groupId: group.id,
            ),
          ),
        );

        if (result != null && context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.transparent,
              elevation: 0,
              padding: EdgeInsets.zero,
              content: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F4EA), // light green background
                  borderRadius: BorderRadius.circular(14),
                  border: const Border(
                    bottom: BorderSide(
                      color: Color(0xFF2E7D32), // dark green bottom line
                      width: 2,
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                        color: Color(0xFF2E7D32),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        result,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20), // Preserving UI Margin
      padding: const EdgeInsets.all(20),        // Preserving UI Padding
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: isDark
              ? Colors.blue.withValues(alpha: 0.4)
              : Colors.blue.withValues(alpha: 0.4),
        ),
        // Preserving UI Gradients
        gradient: isDark
            ? const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0F172A), Color(0xFF111827)],
        )
            : const LinearGradient(
          colors: [Colors.white, Colors.white],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ===== TOP ROW =====
          Row(
            children: [
              /// Avatar Box
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: AppColors.primaryBlue,
                ),

                alignment: Alignment.center,
                child: Text(
                  // Logic: Extract initial
                  group.name.isNotEmpty ? group.name[0].toUpperCase() : "G",
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              const SizedBox(width: 16),

              /// Title + Members
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(Icons.group, size: 14, color: Colors.grey),
                        const SizedBox(width: 6),
                        Text(
                          '${group.members.length} members',
                          style: TextStyle(
                            color: isDark ? Colors.white54 : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              /// ACTIVE Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "ACTIVE",
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          /// ===== GROUP SPENDING BOX =====
          Container(
            // width: 220, // Preserving UI Width
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: isDark ? const Color(0xFF0B1220) : Colors.grey.shade100,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "GROUP SPENDING",
                  style: TextStyle(
                    letterSpacing: 2,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "₹${group.lifetimeTotal.toStringAsFixed(2)}",
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          /// ================= BOTTOM ROW =================
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              /// Avatar Stack Placeholder
              Row(
                children: List.generate(
                  group.members.length.clamp(0, 4),
                      (index) => Container(
                        margin: const EdgeInsets.only(left: 0),
                        transform: index == 0
                            ? null
                            : Matrix4.translationValues(-10, 0, 0),

                        width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.grey.shade400,
                      border: Border.all(
                        color: isDark ? const Color(0xFF0F172A) : Colors.white,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),

              Row(
                children: [
                  /// 3 DOT MENU
                  GestureDetector(
                    onTap: () async {
                      final RenderBox cardBox =
                      context.findRenderObject() as RenderBox;

                      final RenderBox overlay =
                      Overlay.of(context).context.findRenderObject() as RenderBox;

                      final Offset cardPosition =
                      cardBox.localToGlobal(Offset.zero);

                      final Size cardSize = cardBox.size;

                      final selected = await showMenu<String>(
                        context: context,
                        position: RelativeRect.fromLTRB(
                          cardPosition.dx + 20,                       // LEFT OFFSET
                          cardPosition.dy + (cardSize.height / 3),    // CENTER VERTICAL
                          overlay.size.width,
                          overlay.size.height,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 15,
                        color: Theme.of(context).cardColor,
                        items: isAdmin
                            ? [
                          const PopupMenuItem(
                            value: 'rename',
                            child: Text(
                              'Rename Group',
                              style: TextStyle(fontSize: 14),
                            ),
                          ),

                          PopupMenuDivider(
                            height: 1,
                            color: Theme.of(context).brightness == Brightness.dark
                                ? Colors.white.withValues(alpha: 0.08)
                                : Colors.grey.withValues(alpha: 0.25),
                          ),

                          const PopupMenuItem(
                            value: 'clear',
                            child: Text(
                              'Clear Transactions',
                              style: TextStyle(fontSize: 14),
                            ),
                          ),

                          PopupMenuDivider(
                            height: 1,
                            color: Theme.of(context).brightness == Brightness.dark
                                ? Colors.white.withValues(alpha:0.08)
                                : Colors.grey.withValues(alpha:0.25),
                          ),

                          const PopupMenuItem(
                            value: 'delete',
                            child: Text(
                              'Delete Group',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ]
                            : [
                          const PopupMenuItem(
                            value: 'leave',
                            child: Text(
                              'Leave Group',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      );

                      if (selected == null) return;

                      /// ===== SAME ORIGINAL LOGIC =====
                      if (selected == 'rename') {
                        _showRenameDialog(context, ref, group);
                      }


                      if (selected == 'clear') {
                        _showClearTransactionsConfirmation(context, ref, group);
                      }


                      if (selected == 'delete') {
                        _showDeleteGroupConfirmation(context, ref, group);
                      }


                      if (selected == 'leave') {
                        _showLeaveGroupConfirmation(context, ref, group);
                      }
                    },
                    child: Icon(
                      Icons.more_horiz,
                      color: isDark ? Colors.white70 : Colors.black87,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ),
    );
  }
}

//////////////////////////////////////////////////////////////////
/// ================= ACTIVE GROUPS SECTION =================
//////////////////////////////////////////////////////////////////

class _ActiveGroupsSection extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groups = ref.watch(groupProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final count = groups.length;

    return Container(
      padding: const EdgeInsets.fromLTRB(15, 10, 10, 10),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF0F172A)
            : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: isDark
            ? []
            : [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            // blurRadius: 8,
            offset: const Offset(0, 1),
          )
        ],
      ),
      child: Row(
        children: [

          /// Left Icon Box
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF1E293B)
                  : const Color(0xFFEAF2FF),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.groups_outlined,
              size: 26,
              color: AppColors.primaryBlue,
            ),
          ),

          const SizedBox(width: 20),

          /// Right Text Section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ACTIVE GROUPS',
                style: TextStyle(
                  letterSpacing: 1.2,
                  fontSize: 12,
                  color: isDark
                      ? Colors.white54
                      : Colors.grey.shade600,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$count',
                style: Theme.of(context)
                    .textTheme
                    .headlineLarge
                    ?.copyWith(
                  fontWeight: FontWeight.bold, fontSize: 24,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}




class _ExpensesHeroSection extends StatelessWidget {
  final VoidCallback onCreateTap;

  const _ExpensesHeroSection({
    required this.onCreateTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue, // 👈 Solid primary blue
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(40),
        ),
      ),

      child: Column(
        children: [
          Text(
            'Manage Expenses',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 28),
          GestureDetector(
            onTap: onCreateTap,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 28,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.add,
                    color: AppColors.primaryBlue,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'New Group',
                    style: TextStyle(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}



//////////////////////////////////////////////////////////////////
/// ================= CREATE GROUP SHEET =================
//////////////////////////////////////////////////////////////////

void _showCreateGroupDialog(BuildContext context, WidgetRef ref) {
  final nameController = TextEditingController();
  final descController = TextEditingController();
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// HEADER
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(),
                    GestureDetector(
                      onTap: () => Navigator.pop(dialogContext),
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.08)
                              : Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close, size: 18),
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 6),

                const Text(
                  "Create Group",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Organize your shared expenses",
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? Colors.white54 : Colors.grey,
                  ),
                ),

                const SizedBox(height: 26),

                /// GROUP NAME LABEL
                Text(
                  "GROUP NAME",
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),

                const SizedBox(height: 8),

                /// NAME FIELD
                TextField(
                  controller: nameController,
                  textCapitalization: TextCapitalization.words,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: 'e.g. Apartment 4B, Road Trip',
                    hintStyle: TextStyle(
                      color: isDark
                          ? Colors.white38      // 🌙 soft grey in dark mode
                          : Colors.grey.shade500, // ☀️ proper placeholder grey
                      fontSize: 14,
                    ),
                    filled: true,
                    fillColor: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.grey.shade50,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),


                const SizedBox(height: 22),

                /// DESCRIPTION LABEL
                Text(
                  "DESCRIPTION (OPTIONAL)",
                  style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : Colors.black,
                  ),
                ),

                const SizedBox(height: 8),

                /// DESCRIPTION FIELD
                TextField(
                  controller: descController,
                  textCapitalization: TextCapitalization.sentences,
                  maxLines: 3,
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black,
                  ),
                  decoration: InputDecoration(
                    hintText: 'What are these expenses for?',
                    hintStyle: TextStyle(
                      color: isDark
                          ? Colors.white38   // 🌙 soft grey for dark
                          : Colors.grey.shade500, // ☀️ proper placeholder grey
                      fontSize: 14,
                    ),
                    filled: true,
                    fillColor: isDark
                        ? Colors.white.withValues(alpha: 0.05)
                        : Colors.grey.shade50,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                /// BUTTONS
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () async {
                          if (nameController.text.trim().isEmpty) return;

                          await ref.read(groupProvider.notifier).createGroup(
                            name: nameController.text.trim(),
                            description: descController.text.trim(),
                            members: ['You'],
                            adminId: 'You',
                          );

                          if (dialogContext.mounted) {
                            Navigator.pop(dialogContext);
                          }

                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          padding:
                          const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          "Create Group",
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        ),
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          side: BorderSide(
                            color: isDark
                                ? Colors.white24          // 🌙 Dark mode untouched
                                : Colors.grey.shade300,   // ☀️ Light grey border
                            width: 1.2,
                          ),
                          foregroundColor: isDark
                              ? Colors.white70           // 🌙 Dark mode unchanged
                              : Colors.grey.shade600,    // ☀️ Dark grey text
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}


/// ================= RENAME GROUP SHEET =================
void _showRenameDialog(
    BuildContext context,
    WidgetRef ref,
    GroupModel group,
    ) {
  final controller = TextEditingController(text: group.name);
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        backgroundColor:
        isDark ? const Color(0xFF1E293B) : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text("Rename Group"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "Enter new group name",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () async {
              if (controller.text.trim().isEmpty) return;

              await ref.read(groupProvider.notifier).renameGroup(
                groupId: group.id,
                newName: controller.text.trim(),
              );

              if (context.mounted) {
                Navigator.pop(context);
              }

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("Group renamed successfully"),
                ),
              );
            },
            child: const Text("Save"),
          ),
        ],
      );
    },
  );
}


///=============== DELETE GROUP SHEET =================
void _showDeleteGroupConfirmation(
    BuildContext context,
    WidgetRef ref,
    GroupModel group,
    ) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showDialog(
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        backgroundColor:
        isDark ? const Color(0xFF1E293B) : Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "Delete Group",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                "Are you sure? You are the owner. This will remove the group for All members permanently.",
                style: TextStyle(
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 28),

              Row(
                children: [

                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: Colors.grey.shade400, // 👈 Grey border
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Cancel"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {

                        await ref.read(groupProvider.notifier)
                            .deleteGroup(group.id);

                        if (context.mounted) {
                          Navigator.pop(context);
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Group deleted successfully"),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      child: const Text("Delete"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}

///=============== CLEAR TRANSACTIONS POP-UP SHEET =================
void _showClearTransactionsConfirmation(
    BuildContext context,
    WidgetRef ref,
    GroupModel group,
    ) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showDialog(
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        backgroundColor:
        isDark ? const Color(0xFF1E293B) : Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "Clear Transactions",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                "Are you sure you want to clear all transactions in this group?\n\nThis action cannot be undone.",
                style: TextStyle(
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 28),

              Row(
                children: [

                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: Colors.grey.shade400, // 👈 Grey border
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Cancel"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {

                        await ref.read(groupProvider.notifier)
                            .clearTransactions(group.id);

                        if (context.mounted) {
                          Navigator.pop(context);
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("All transactions cleared"),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      child: const Text("Clear"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}


///=============== LEAVE GROUP POP-UP SHEET =================
void _showLeaveGroupConfirmation(
    BuildContext context,
    WidgetRef ref,
    GroupModel group,
    ) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showDialog(
    context: context,
    builder: (_) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        backgroundColor:
        isDark ? const Color(0xFF1E293B) : Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "Leave Group",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                "Are you sure you want to leave this group?",
                style: TextStyle(
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 28),

              Row(
                children: [

                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Cancel"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () async {

                        final updatedMembers =
                        List<String>.from(group.members)
                          ..remove('You');

                        if (updatedMembers.isEmpty) {
                          await ref.read(groupProvider.notifier)
                              .deleteGroup(group.id);
                        } else {
                          await ref.read(groupProvider.notifier)
                              .leaveGroup(
                            groupId: group.id,
                            memberName: 'You',
                          );
                        }

                        if (context.mounted) {
                          Navigator.pop(context);
                        }

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("You left the group"),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      child: const Text("Leave"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    },
  );
}
