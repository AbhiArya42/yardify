import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bookingyard/core/widgets/app_header.dart';
import 'package:bookingyard/core/theme/app_colors.dart';
import '../../data/models/group_model.dart';
import '../providers/group_provider.dart';


class GroupDetailsScreen extends ConsumerWidget {
  final String groupId;

  const GroupDetailsScreen({
    super.key,
    required this.groupId
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groups = ref.watch(groupProvider);


    final group = groups.firstWhere(
          (g) => g.id == groupId,
      orElse: () => throw Exception("Group not found"),
    );


    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const AppHeader(),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: _GroupDetailsContent(group: group),
            ),
          ),
        ],
      ),
    );
  }
}

//////////////////////////////////////////////////////////////////
/// ================= GROUP DETAILS CONTENT =================
//////////////////////////////////////////////////////////////////

class _GroupDetailsContent extends ConsumerWidget  {
  final GroupModel group;

  const _GroupDetailsContent({required this.group});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final secondaryText = Theme.of(context).textTheme.bodySmall?.color;
    final updatedGroup = ref
        .watch(groupProvider)
        .firstWhere((g) => g.id == group.id);


    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // const SizedBox(height: 8),

        /// GROUP TITLE
        Text(
          updatedGroup.name,
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 6),

        Text(
          "Roommates",
          style: TextStyle(color: secondaryText),
        ),
        const SizedBox(height: 8),
        _buildMembersAvatar(updatedGroup.members),


        const SizedBox(height: 20),

        /// ACTION BUTTONS
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  _showAddTransactionDialog(context, ref, updatedGroup);
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  foregroundColor: Colors.white,
                  // 📏 Reduced horizontal padding slightly to give the content more room
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: FittedBox(
                  // 🛡️ This is the magic: It scales the content down to fit instead of overflowing
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min, // 🎯 Ensures the row only takes needed space
                    children: [
                      const Icon(Icons.add, size: 22), // Slightly smaller icon for better balance
                      const SizedBox(width: 6),        // Tightened spacing from 12 to 6
                      const Text(
                        "Add\nTransaction",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,                // Adjusted base size for better fit
                          fontWeight: FontWeight.bold,
                          height: 1.1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(
                    color: isDark ? Colors.white24 : Colors.grey.shade300,
                  ),
                  // 📏 Increased padding and border radius (24) for the pill shape
                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: FittedBox(
                  // 🛡️ Scales the icon and text to fit without overflow
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // 📄 Icon matching the "File with arrow" in the reference
                      const Icon(Icons.file_download_outlined, size: 22),
                      const SizedBox(width: 8),
                      const Text(
                        "Back To\nDashboard",
                        textAlign: TextAlign.start, // Left-aligned stack as seen in image
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          height: 1.1, // Tightens space between the two lines
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),

        /// SETTLEMENT TIP

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark
                ? AppColors.primaryBlue.withValues(alpha: 0.1)
                : AppColors.primaryBlue,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Colors.white,
                    size: 26,
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    "Settlement Tip",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                "Always record payments immediately to keep balances accurate for everyone.",
                style: TextStyle(
                  color: isDark
                      ? Colors.white70
                      : Colors.white.withValues(alpha: 0.85),
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),


        const SizedBox(height: 24),

        /// CURRENT BALANCES
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "CURRENT BALANCES",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (updatedGroup.adminId != "You") {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Only admin can settle the group")),
                        );
                        return;
                      }

                      _showSettlementConfirmation(
                        context,
                        ref,
                        updatedGroup.id,
                      );
                    },


                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text("Mark Settled"),
                  )
                ],
              ),

              const SizedBox(height: 16),

              const SizedBox(height: 16),

              Builder(
                builder: (_) {
                  final balances = _calculateBalances(updatedGroup);
                  final totalSpent = _calculateTotalSpent(updatedGroup);

                  return Column(
                    children: updatedGroup.members.map((member) {
                      final balance = balances[member] ?? 0;
                      final spentAmount = totalSpent[member] ?? 0;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withValues(alpha: 0.05)
                              : Colors.green.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  member,
                                  style: const TextStyle(fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 4),

                                /// 🔥 REAL TOTAL SPENT
                                Text(
                                  "Spent: ₹${spentAmount.toStringAsFixed(2)}",
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            ),
                            Text(
                              balance >= 0
                                  ? "Gets Back ₹${balance.toStringAsFixed(2)}"
                                  : "Owes ₹${balance.abs().toStringAsFixed(2)}",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: balance >= 0 ? Colors.green : Colors.red,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  );
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        /// INVITE OR LEAVE
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "INVITE OR LEAVE",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [

                  /// INVITE
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _showInviteDialog(context, ref, updatedGroup);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text("Invite"),
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// LEAVE
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {

                        /// CASE 1: Only admin (single member)
                        if (group.members.length == 1) {
                          _showDeleteGroupConfirmation(
                            context,
                            ref,
                            group,
                          );
                          return;
                        }

                        /// CASE 2: Admin + multiple members
                        if (group.adminId == "You") {
                          _showSelectNewAdminDialog(
                            context,
                            ref,
                            group,
                          );
                          return;
                        }

                        /// CASE 3: Normal member
                        _showNormalLeaveConfirmation(
                          context,
                          ref,
                          group,
                        );
                      },


                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: const Text("Leave"),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),

        // const SizedBox(height: 16),
        // const Divider(),

        _buildHistorySection(context, ref, updatedGroup, isDark),

      ],
    );
  }






  ///=============== CALCULATE BALANCES ================

  Map<String, double> _calculateBalances(GroupModel group) {
    final balances = <String, double>{};

    for (var member in group.members) {
      balances[member] = 0.0;
    }

    if (group.transactions.isEmpty) return balances;

    for (var tx in group.transactions) {

      // Skip settlement transactions
      if (tx.isSettlement) continue;

      // Skip old transactions if settled
      final settledAt = group.lastSettledAt;
      if (settledAt != null) {
        if (!tx.createdAt.isAfter(settledAt)) {
          continue;
        }
      }

      // SAFETY: Avoid division by zero
      if (tx.participants.isEmpty) continue;

      final splitAmount = tx.amount / tx.participants.length;

      for (var member in tx.participants) {
        if (balances.containsKey(member)) {
          balances[member] =
              (balances[member] ?? 0) - splitAmount;
        }
      }

      if (balances.containsKey(tx.paidBy)) {
        balances[tx.paidBy] =
            (balances[tx.paidBy] ?? 0) + tx.amount;
      }
    }

    return balances;
  }



  ///=============== CALCULATE TOTAL SPENT =================
  Map<String, double> _calculateTotalSpent(GroupModel group) {
    final spent = <String, double>{};

    for (var member in group.members) {
      spent[member] = 0.0;
    }

    if (group.transactions.isEmpty) return spent;

    for (var tx in group.transactions) {
      // 👇 Proper filtering
      if (group.lastSettledAt != null &&
          !tx.createdAt.isAfter(group.lastSettledAt!)) {
        continue;
      }

      spent[tx.paidBy] =
          (spent[tx.paidBy] ?? 0) + tx.amount;
    }

    return spent;
  }




  ///=============== MEMBERS AVATAR STACK ========================
  Widget _buildMembersAvatar(List<String> members) {
    const int maxVisible = 4;

    final visibleMembers =
    members.length > maxVisible ? members.take(maxVisible).toList() : members;

    final remainingCount =
    members.length > maxVisible ? members.length - maxVisible : 0;

    return SizedBox(
      height: 40,
      child: Stack(
        children: [
          for (int index = 0; index < visibleMembers.length; index++)
            Positioned(
              left: index * 24,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.grey.shade300,
                child: Text(
                  visibleMembers[index][0].toUpperCase(),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),

          if (remainingCount > 0)
            Positioned(
              left: maxVisible * 24,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.primaryBlue,
                child: Text(
                  "+$remainingCount",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }



  ///=============== HISTORY ITEM ========================
  Widget _buildHistorySection(
      BuildContext context,
      WidgetRef ref,
      GroupModel group,
      bool isDark,
      ) {
    final transactions = group.transactions.reversed.toList();

    /// Group by date
    final Map<String, List<ExpenseTransaction>> grouped = {};

    for (var tx in transactions) {

      final now = DateTime.now();
      final txDate = tx.createdAt;

      final today = DateTime(now.year, now.month, now.day);
      final yesterday = today.subtract(const Duration(days: 1));
      final txOnlyDate = DateTime(txDate.year, txDate.month, txDate.day);

      String dateKey;

      if (txOnlyDate == today) {
        dateKey = "Today";
      } else if (txOnlyDate == yesterday) {
        dateKey = "Yesterday";
      } else {
        dateKey = "${txDate.day} ${_monthName(txDate.month)} ${txDate.year}";
      }

      grouped.putIfAbsent(dateKey, () => []);
      grouped[dateKey]!.add(tx);
    }


    return Container(
    margin: const EdgeInsets.symmetric(vertical: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF111827) : Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: isDark
            ? []
            : [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 6),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "History",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  Container(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.06)
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text("Show 10"),
                  ),
                  const SizedBox(width: 14),
                  Text("${transactions.length} items",
                      style: TextStyle(
                        color:
                        isDark ? Colors.white54 : Colors.grey.shade600,
                      )),
                ],
              )
            ],
          ),

          const SizedBox(height: 20),

          /// EMPTY STATE
          if (transactions.isEmpty)
            Container(
              height: 220,
              alignment: Alignment.center,
              child: Text(
                "No transactions recorded in this group yet.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontStyle: FontStyle.italic,
                  color:
                  isDark ? Colors.white54 : Colors.grey.shade400,
                ),
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: grouped.entries.map((entry) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// DATE LABEL
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                        entry.key,
                        style: TextStyle(
                          fontSize: 16,
                          color: isDark
                              ? Colors.white70
                              : Colors.grey.shade600,
                        ),
                      ),
                    ),

                    ...entry.value.map((tx) => _historyCard(tx, isDark, context, ref, group)),

                    const SizedBox(height: 16),
                  ],
                );
              }).toList(),
            ),
        ],
      ),
    );
  }

  Widget _historyCard(
      ExpenseTransaction tx,
      bool isDark,
      BuildContext context,
      WidgetRef ref,
      GroupModel group,
      ) {
    final categoryColors = {
      "Food & Drinks": Colors.teal,
      "Shopping": Colors.pink,
      "Transport": Colors.blue,
      "Settlement": Colors.green,
      "Groceries":  Colors.orange,
      "Utilities": Colors.yellow,
    };

    final categoryIcons = {
      "Food & Drinks": Icons.restaurant,
      "Shopping": Icons.shopping_bag,
      "Transport": Icons.directions_car,
      "Settlement": Icons.check_circle,
      "Groceries": Icons.local_grocery_store,
      "Utilities": Icons.bolt_outlined,
    };

    final color =
        categoryColors[tx.category] ?? Colors.grey;
    final icon =
        categoryIcons[tx.category] ?? Icons.receipt_long;

    return GestureDetector(
        onTap: () {
          _showTransactionDetailsSheet(
            context,
            ref,
            group,
            tx,
          );
        },
        child: Container(
        margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.grey.shade200,
        ),
      ),
      child: Row(
        children: [

          /// ICON BOX
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: color),
          ),

          const SizedBox(width: 14),

          /// DETAILS
          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                Text(
                  tx.title,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  tx.isSettlement
                      ? "Group settled successfully."
                      : "Paid by. ${tx.paidBy}",
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark
                        ? Colors.white54
                        : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),

          /// RIGHT SIDE
          Column(
            crossAxisAlignment:
            CrossAxisAlignment.end,
            children: [
              Text(
                "₹${tx.amount.toStringAsFixed(0)}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 6),

              if (!tx.isSettlement)
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Text(
                    tx.category,
                    style: TextStyle(
                      fontSize: 10,
                      color: color,
                    ),
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: tx.isSettlement
                        ? Colors.green.withValues(alpha: 0.15)
                        : color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    tx.isSettlement ? "Settled" : tx.category,
                    style: TextStyle(
                      fontSize: 11,
                      color: tx.isSettlement ? Colors.green : color,
                    ),
                  ),
                )
            ],
          ),
        ],
      ),
        ),
    );
  }
}


///=================== INVITE MEMBER ================
void _showInviteDialog(
    BuildContext context,
    WidgetRef ref,
    GroupModel group,
    ) {
  final controller = TextEditingController();

  showDialog(
    context: context,
    builder: (_) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text("Invite Member"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "Enter member name",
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

              await ref.read(groupProvider.notifier).inviteMember(
                groupId: group.id,
                memberName: controller.text.trim(),
              );

              if (context.mounted) {
                Navigator.pop(context);
              }

            },
            child: const Text("Invite"),
          ),
        ],
      );
    },
  );
}


///=================== ADD TRANSACTION ================
void _showAddTransactionDialog(
    BuildContext context,
    WidgetRef ref,
    GroupModel group, {
      ExpenseTransaction? existingTx,
    }) {
  final amountController = TextEditingController(
    text: existingTx?.amount.toString() ?? "",
  );

  final titleController = TextEditingController(
    text: existingTx?.title ?? "",
  );


  // State Management
  String selectedPaidBy =
      existingTx?.paidBy ?? group.members.first;
  String selectedCategory =
      existingTx?.category ?? "Groceries";
  String splitMethod = "Equally";
  final selectedParticipants =
      existingTx?.participants.toList() ??
          [...group.members];
  final formKey = GlobalKey<FormState>();


  final List<Map<String, dynamic>> categories = [
    {"name": "Groceries", "icon": Icons.local_grocery_store, "color": Colors.orange},
    {"name": "Food & Drinks", "icon": Icons.coffee, "color": Colors.teal},
    {"name": "Shopping", "icon": Icons.shopping_bag, "color": Colors.pink},
    {"name": "Transport", "icon": Icons.directions_car, "color": Colors.blue},
    {"name": "Utilities", "icon": Icons.bolt_outlined, "color": Colors.yellow},
    {"name": "Other", "icon": Icons.more_horiz, "color": Colors.grey},
  ];

  final isDark = Theme.of(context).brightness == Brightness.dark;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) {
      return StatefulBuilder(
        builder: (context, setState) {
          final fieldBg = isDark ? const Color(0xFF111827) : const Color(0xFFF8FAFC);
          final borderColor = isDark ? Colors.white10 : Colors.grey.shade300;
          final labelStyle = TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
            color: isDark ? Colors.white70 : Colors.blueGrey,
            letterSpacing: 0.5,
          );

          return Container(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0F172A) : Colors.white,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.85,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// 1. TOP HANDLE & HEADER (Fixed)
                  const SizedBox(height: 12),
                  Container(
                    width: 40, height: 4,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white24 : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 48),
                        const Text("Add New Expense", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () => Navigator.pop(context),
                        )
                      ],
                    ),
                  ),

                  /// 2. SCROLLABLE CONTENT (Responsive)
                  Flexible(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
                      child: Form(
                        key: formKey,

                        child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          /// DESCRIPTION
                          Text("DESCRIPTION", style: labelStyle),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: titleController,
                            textCapitalization: TextCapitalization.sentences,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Description is required";
                              }
                              return null;
                            },
                            decoration: _buildInputDecoration(fieldBg, borderColor, "What was this expense for?", isDark),
                          ),

                          const SizedBox(height: 20),

                          /// AMOUNT
                          Text("AMOUNT (₹)", style: labelStyle),
                          const SizedBox(height: 8),
                          TextFormField(
                            controller: amountController,
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return "Amount is required";
                              }
                              final amount = double.tryParse(value);
                              if (amount == null || amount <= 0) {
                                return "Enter valid amount";
                              }
                              return null;
                            },
                            decoration: _buildInputDecoration(fieldBg, borderColor, "Enter amount", isDark),
                          ),

                          const SizedBox(height: 20),

                          /// WHO PAID (From Reference)
                          Text("WHO PAID?", style: labelStyle),
                          const SizedBox(height: 8),
                          GestureDetector(
                            onTap: () async {
                              final overlay =
                              Overlay.of(context).context.findRenderObject() as RenderBox;

                              final screenWidth = overlay.size.width;
                              final screenHeight = overlay.size.height;

                              final menuWidth = screenWidth * 0.7;
                              final left = (screenWidth - menuWidth) / 2;

                              final selected = await showMenu<String>(
                                context: context,
                                position: RelativeRect.fromLTRB(
                                  left,
                                  screenHeight * 0.30,
                                  left,
                                  screenHeight * 0.30,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                elevation: 12,
                                color: isDark ? const Color(0xFF1E293B) : Colors.white,
                                constraints: BoxConstraints(
                                  minWidth: menuWidth,
                                  maxWidth: menuWidth,
                                ),
                                items: group.members
                                    .map(
                                      (m) => PopupMenuItem<String>(
                                    value: m,
                                    child: Row(
                                      children: [
                                        const Icon(Icons.person, size: 18),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Text(
                                            m,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                    .toList(),
                              );

                              if (selected != null) {
                                setState(() => selectedPaidBy = selected);
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 14),
                              decoration: BoxDecoration(
                                color: fieldBg,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: borderColor),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.person, size: 18),
                                      const SizedBox(width: 8),
                                      Text(selectedPaidBy),
                                    ],
                                  ),
                                  const Icon(Icons.keyboard_arrow_down),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          /// CATEGORY & SPLIT METHOD ROW
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("CATEGORY", style: labelStyle),
                                    const SizedBox(height: 8),
                                    GestureDetector(
                                      onTap: () async {
                                        final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

                                        final selected = await showMenu<String>(
                                          context: context,
                                          // ✅ Responsive Positioning: Uses safer margins to avoid edge-bleeding
                                          position: RelativeRect.fromLTRB(
                                            overlay.size.width * 0.1,
                                            overlay.size.height * 0.3,
                                            overlay.size.width * 0.1,
                                            overlay.size.height * 0.3,
                                          ),
                                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                                          elevation: 12,
                                          color: isDark ? const Color(0xFF1E293B) : Colors.white,
                                          // ✅ Responsive Width: 85% width on small screens ensures it doesn't overflow
                                          constraints: BoxConstraints(
                                            minWidth: overlay.size.width * 0.5,
                                            maxWidth: overlay.size.width * 0.85,
                                          ),
                                          items: categories.map((cat) => PopupMenuItem<String>(
                                            value: cat['name'] as String,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  cat['icon'] as IconData,
                                                  color: cat['color'] as Color,
                                                  size: 18,
                                                ),
                                                const SizedBox(width: 10),
                                                // ✅ FIX 1: Flexible ensures long category names in the menu don't overflow
                                                Flexible(
                                                  child: Text(
                                                    cat['name'] as String,
                                                    overflow: TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          )).toList(),
                                        );

                                        if (selected != null) {
                                          setState(() => selectedCategory = selected);
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                        decoration: BoxDecoration(
                                          color: fieldBg,
                                          borderRadius: BorderRadius.circular(14),
                                          border: Border.all(color: borderColor),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            // ✅ FIX 2: Wrapped the inner icon+text in Expanded
                                            // This forces the category name to stay in its lane so the arrow doesn't disappear
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    categories.firstWhere((c) => c['name'] == selectedCategory)['icon'] as IconData,
                                                    color: categories.firstWhere((c) => c['name'] == selectedCategory)['color'] as Color,
                                                    size: 18,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  // ✅ FIX 3: Flexible + Ellipsis handles ultra-long names on narrow phones
                                                  Flexible(
                                                    child: Text(
                                                      selectedCategory,
                                                      style: const TextStyle(fontSize: 14),
                                                      overflow: TextOverflow.ellipsis,
                                                      maxLines: 1,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const Icon(Icons.keyboard_arrow_down, size: 20),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("SPLIT METHOD", style: labelStyle),
                                    const SizedBox(height: 8),
                                    GestureDetector(
                                      onTap: () async {
                                        final overlay =
                                        Overlay.of(context).context.findRenderObject() as RenderBox;

                                        final selected = await showMenu<String>(
                                          context: context,
                                          position: RelativeRect.fromLTRB(
                                            overlay.size.width * 0.3,
                                            overlay.size.height * 0.4,
                                            overlay.size.width * 0.3,
                                            overlay.size.height * 0.4,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(18),
                                          ),
                                          elevation: 12,
                                          color: isDark ? const Color(0xFF1E293B) : Colors.white,
                                          constraints: BoxConstraints(
                                            minWidth: overlay.size.width * 0.5,
                                            maxWidth: overlay.size.width * 0.6,
                                          ),
                                          items: ["Equally", "Percentage", "Unequally"]
                                              .map(
                                                (s) => PopupMenuItem<String>(
                                              value: s,
                                              child: Text(s),
                                            ),
                                          )
                                              .toList(),
                                        );

                                        if (selected != null) {
                                          setState(() => splitMethod = selected);
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 14),
                                        decoration: BoxDecoration(
                                          color: fieldBg,
                                          borderRadius: BorderRadius.circular(14),
                                          border: Border.all(color: borderColor),
                                        ),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(splitMethod),
                                            const Icon(Icons.keyboard_arrow_down),
                                          ],
                                        ),
                                      ),
                                    ),

                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          /// PARTICIPANTS CHIPS (From Reference)
                          Divider(
                            color: Theme.of(context).brightness == Brightness.dark
                                ? Colors.white.withValues(alpha: 0.08)
                                : Colors.grey.shade300,
                            thickness: 1,
                          ),


                          const SizedBox(height: 12),
                          Text("TAP TO EXCLUDE / INCLUDE MEMBERS", style: labelStyle.copyWith(fontSize: 12)),
                          const SizedBox(height: 12),


                          Wrap(
                            spacing: 8, // ↔️ Horizontal gap between pills
                            runSpacing: 10, // ↕️ Vertical gap between rows (prevents RenderFlex overflow)
                            children: group.members.map((member) {
                              final isSelected = selectedParticipants.contains(member);

                              // --- Specific Colors from Reference ---
                              // Background: Light blue fill
                              final bgSelected = isDark ? const Color(0xFF1E293B) : const Color(0xFFE0F2FE);
                              // Border: Distinct blue stroke
                              final borderSelected = isDark ? AppColors.primaryBlue : const Color(0xFF0284C7);
                              // Text/Icon: Darker blue for contrast
                              final contentSelected = isDark ? Colors.white : const Color(0xFF0369A1);

                              return GestureDetector(
                                onTap: () => setState(() {
                                  isSelected ? selectedParticipants.remove(member) : selectedParticipants.add(member);
                                }),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                  decoration: BoxDecoration(
                                    // 🎨 Background fill added to match the reference
                                    color: isSelected ? bgSelected : Colors.transparent,
                                    borderRadius: BorderRadius.circular(24), // High radius for "Pill" look
                                    border: Border.all(
                                      color: isSelected ? borderSelected : Colors.grey.shade400,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        member,
                                        style: TextStyle(
                                          color: isSelected ? contentSelected : Colors.grey.shade600,
                                          fontWeight: FontWeight.w600, // Semi-bold as seen in image
                                          fontSize: 14,
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Icon(
                                        Icons.close,
                                        size: 16, // Sized to match the reference text height
                                        color: isSelected ? contentSelected : Colors.grey.shade600,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),



                          const SizedBox(height: 8),
                          Text("* Deselected members won't pay for this.", style: TextStyle(fontSize: 12, color: isDark ? Colors.white38 : Colors.grey)),
                          const SizedBox(height: 20),
                        ],
                      ),
                    )
                    ),
                  ),

                  /// 3. BOTTOM ACTION BUTTON (Android safe)
                  SafeArea(
                    top: false,
                    child: AnimatedPadding(
                      duration: const Duration(milliseconds: 150),
                      curve: Curves.easeOut,
                      padding: EdgeInsets.only(
                        left: 24,
                        right: 24,
                        top: 12,
                        bottom: MediaQuery.of(context).viewInsets.bottom +
                            MediaQuery.of(context).padding.bottom +
                            12,
                      ),
                      child: SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryBlue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 0,
                          ),
                          onPressed: () async {
                            if (!formKey.currentState!.validate()) return;

                            if (selectedParticipants.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text("Select at least one participant"),
                                ),
                              );
                              return;
                            }

                            final amount =
                            double.parse(amountController.text.trim());

                            if (existingTx == null) {
                              await ref.read(groupProvider.notifier).addTransaction(
                                groupId: group.id,
                                transaction: ExpenseTransaction(
                                  id: DateTime.now()
                                      .millisecondsSinceEpoch
                                      .toString(),
                                  title: titleController.text.trim(),
                                  amount: amount,
                                  paidBy: selectedPaidBy,
                                  participants: selectedParticipants,
                                  createdAt: DateTime.now(),
                                  category: selectedCategory,
                                ),
                              );
                            } else {
                              await ref.read(groupProvider.notifier).updateTransaction(
                                groupId: group.id,
                                updatedTx: ExpenseTransaction(
                                  id: existingTx.id,
                                  title: titleController.text.trim(),
                                  amount: amount,
                                  paidBy: selectedPaidBy,
                                  participants: selectedParticipants,
                                  createdAt: existingTx.createdAt,
                                  category: selectedCategory,
                                ),
                              );
                            }

                            if (context.mounted) {
                              Navigator.pop(context);
                            }
                          },
                          child: const Text(
                            "Add Expense",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

InputDecoration _buildInputDecoration(Color fill, Color border, String? hint, bool isDark) {
  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(color: isDark ? Colors.white24 : Colors.grey, fontSize: 14),
    filled: true,
    fillColor: fill,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: border, width: 1),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
    ),
  );
}


///=================== SETTLE GROUP POP-UP ================
void _showSettlementConfirmation(
    BuildContext context,
    WidgetRef ref,
    String groupId,
    ) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        backgroundColor:
        isDark ? const Color(0xFF111827) : Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Settle Group Balances",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              Text(
                "This will record a settlement for the group's current balances and mark them as settled in the history. Balances will be cleared visually after settlement.",
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: isDark ? Colors.white70 : Colors.black87,
                ),
              ),

              const SizedBox(height: 28),

              /// Buttons Row
              Row(
                children: [

                  /// Cancel
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () =>
                          Navigator.pop(dialogContext),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(18),
                        ),
                        side: BorderSide(
                          color: isDark
                              ? Colors.white24
                              : Colors.grey.shade300,
                        ),
                      ),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 16),

                  /// Settle Now
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        await ref
                            .read(groupProvider.notifier)
                            .markSettled(groupId);

                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(
                            vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(18),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        "Settle Now",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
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


///=================== LEAVE GROUP CONFIRMATION POP-UP ================
void _showNormalLeaveConfirmation(
    BuildContext context,
    WidgetRef ref,
    GroupModel group,
    ) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showDialog(
    context: context,
    builder: (dialogContext) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        backgroundColor:
        isDark ? const Color(0xFF111827) : Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              const Text(
                "Leave Group",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                "Are you sure you want to leave this group?",
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: isDark
                      ? Colors.white70
                      : Colors.black87,
                ),
              ),

              const SizedBox(height: 30),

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

                  const SizedBox(width: 16),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {

                        await ref
                            .read(groupProvider.notifier)
                            .leaveGroup(
                          groupId: group.id,
                          memberName: "You",
                        );

                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                        }

                        /// 🔥 Remove screen & go back
                        if (context.mounted) {
                          Navigator.pop(context, "You left this group");
                        }
                      },
                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child:
                      const Text("Leave Group"),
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


///===================== SELECT NEW ADMIN POP-UP ================
void _showSelectNewAdminDialog(
    BuildContext context,
    WidgetRef ref,
    GroupModel group,
    ) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  String? selectedAdmin;

  final otherMembers =
  group.members.where((m) => m != "You").toList();

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            backgroundColor:
            isDark ? const Color(0xFF111827) : Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Transfer Ownership",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "Select a new admin before leaving the group.",
                    style: TextStyle(height: 1.4),
                  ),

                  const SizedBox(height: 16),

                  ...otherMembers.map((member) {
                    final isSelected =
                        selectedAdmin == member;

                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(member),
                      leading: Radio<String>(
                        value: member,
                        groupValue: selectedAdmin,
                        onChanged: (value) {
                          setState(() {
                            selectedAdmin = value;
                          });
                        },
                      ),
                    );
                  }),

                  const SizedBox(height: 16),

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
                          onPressed: selectedAdmin == null
                              ? null
                              : () async {

                            await ref
                                .read(groupProvider.notifier)
                                .leaveGroup(
                              groupId: group.id,
                              memberName: "You",
                              newAdminId:
                              selectedAdmin,
                            );

                            if (dialogContext.mounted) {
                              Navigator.pop(dialogContext);
                            }

                            if (context.mounted) {
                              Navigator.pop(context, "You left the group successfully");
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white, // 👈 Text color white
                          ),
                          child:
                          const Text("Transfer & Leave"),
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
    },
  );
}


///=================== DELETE GROUP CONFIRMATION POP-UP ================
void _showDeleteGroupConfirmation(
    BuildContext context,
    WidgetRef ref,
    GroupModel group,
    ) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  showDialog(
    context: context,
    builder: (dialogContext) {
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        backgroundColor:
        isDark ? const Color(0xFF111827) : Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              const Text(
                "Delete Group",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                "You are the only member. Leaving will permanently delete this group.\n\nThis action cannot be undone.",
                style: TextStyle(
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 30),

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

                  const SizedBox(width: 16),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {

                        await ref
                            .read(groupProvider.notifier)
                            .deleteGroup(group.id);

                        if (dialogContext.mounted) {
                          Navigator.pop(dialogContext);
                        }

                        if (context.mounted) {
                          Navigator.pop(context, "Group deleted successfully");
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white, // 👈 Text color white
                      ),
                      child:
                      const Text("Delete Group"),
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

///===================== SHOW TRANSACTION DETAILS POP-UP ================
void _showTransactionDetailsSheet(
    BuildContext context,
    WidgetRef ref,
    GroupModel group,
    ExpenseTransaction tx,
    ) {
  final isDark = Theme.of(context).brightness == Brightness.dark;

  final isOwner = tx.paidBy == "You";
  final isWithin24Hours =
      DateTime.now().difference(tx.createdAt).inHours < 1;

  final canEditDelete =
      isOwner && isWithin24Hours && !tx.isSettlement;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) {
      final bottomPadding =
          MediaQuery.of(context).padding.bottom;

      return SafeArea(
          top: false,
          child: AnimatedPadding(
              duration: const Duration(milliseconds: 150),
              padding: EdgeInsets.only(
                bottom: bottomPadding + 1,
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF0F172A) : Colors.white,
                  borderRadius: BorderRadius.circular(28),
                ),
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                  // child: SingleChildScrollView(
                    child: Column(

                    mainAxisSize: MainAxisSize.min,
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [

            /// TITLE
            Text(
              tx.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              "${tx.createdAt.day} ${_monthName(tx.createdAt.month)} ${tx.createdAt.year}, "
                  "${TimeOfDay.fromDateTime(tx.createdAt).format(context)}",
              style: TextStyle(
                color: isDark ? Colors.white54 : Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 20),

            /// PAID BY + TOTAL
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.05)
                    : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Paid By"),
                      Text(
                        tx.paidBy,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Total Amount"),
                      Text(
                        "₹${tx.amount.toStringAsFixed(2)}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Text(
              "SPLIT DETAILS",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
                color: isDark ? Colors.white70 : Colors.blueGrey,
              ),
            ),

            const SizedBox(height: 14),

                     /// SPLIT DETAILS LIST
                     ConstrainedBox(
                       constraints: BoxConstraints(
                         maxHeight: tx.participants.length > 4
                             ? 260
                             : tx.participants.length * 70,
                       ),
                       child: ListView.builder(
                         shrinkWrap: true,
                         physics: tx.participants.length > 4
                             ? const BouncingScrollPhysics()
                             : const NeverScrollableScrollPhysics(),
                         itemCount: tx.participants.length,
                         itemBuilder: (context, index) {
                           final member = tx.participants[index];
                           final splitAmount =
                               tx.amount / tx.participants.length;

                           return Container(
                             margin: const EdgeInsets.only(bottom: 12),
                             padding: const EdgeInsets.all(14),
                             decoration: BoxDecoration(
                               color: isDark
                                   ? Colors.white.withValues(alpha: 0.05)
                                   : Colors.grey.shade50,
                               borderRadius: BorderRadius.circular(14),
                             ),
                             child: Row(
                               mainAxisAlignment:
                               MainAxisAlignment.spaceBetween,
                               children: [
                                 Text(member),
                                 Text(
                                   "₹${splitAmount.toStringAsFixed(2)}",
                                   style: const TextStyle(
                                       fontWeight: FontWeight.bold),
                                 ),
                               ],
                             ),
                           );
                         },
                       ),
                     ),


                     const SizedBox(height: 20),

            /// EDIT + DELETE
            if (canEditDelete)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _showAddTransactionDialog(
                          context,
                          ref,
                          group,
                          existingTx: tx,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Edit"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        Navigator.pop(context);
                        await ref
                            .read(groupProvider.notifier)
                            .deleteTransaction(
                          groupId: group.id,
                          transactionId: tx.id,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text("Delete"),
                    ),
                  ),
                ],
              ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  side: BorderSide(
                    color: isDark
                        ? Colors.white24
                        : Colors.grey.shade300,
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text(
                  "Close",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

          ],
        ),
                  ),
                ),
          );

    },
  );
}


String _monthName(int month) {
  const months = [
    "Jan","Feb","Mar","Apr","May","Jun",
    "Jul","Aug","Sep","Oct","Nov","Dec"
  ];
  return months[month - 1];
}