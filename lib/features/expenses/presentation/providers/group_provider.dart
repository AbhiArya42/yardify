import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/group_model.dart';
import 'expense_provider.dart';
import '../../data/repositories/group_repository.dart';


final groupProvider =
StateNotifierProvider<GroupNotifier, List<GroupModel>>((ref) {
  final repository = ref.read(groupRepositoryProvider);
  return GroupNotifier(repository);
});

class GroupNotifier extends StateNotifier<List<GroupModel>> {
  final GroupRepository  _repository;

  GroupNotifier(this._repository) : super([]);


  /// ================= LOAD GROUPS =================
  void loadGroups() {
    state = _repository.getGroups();
  }

  /// ================= CREATE GROUP =================
  Future<void> createGroup({
    required String name,
    required String description,
    required List<String> members,
    required String adminId,

  }) async {
    final group = await _repository.createGroup(
      name: name,
      description: description,
      members: members,
      adminId: adminId,
    );

    state = [...state, group];
  }

  /// ================= DELETE GROUP =================
  Future<void> deleteGroup(String id) async {
    await _repository.deleteGroup(id);
    state = state.where((g) => g.id != id).toList();
  }

  /// ================= INVITE MEMBER =================
  Future<void> inviteMember({
    required String groupId,
    required String memberName,
  }) async {
    final updated = await _repository.inviteMember(
      groupId: groupId,
      memberName: memberName,
    );

    if (updated != null) {
      state = state
          .map<GroupModel>((g) => g.id == groupId ? updated : g)
          .toList();

    }
  }

  /// ================= LEAVE GROUP =================
  Future<void> leaveGroup({
    required String groupId,
    required String memberName,
    String? newAdminId,
  }) async {

    final updatedGroup =
    await _repository.leaveGroup(
      groupId: groupId,
      memberName: memberName,
      newAdminId: newAdminId,
    );

    /// 🔥 If group deleted (only member case)
    if (updatedGroup == null) {
      state = state
          .where((g) => g.id != groupId)
          .toList();
      return;
    }

    /// 🔥 If current user left → remove group from state
    if (!updatedGroup.members.contains("You")) {
      state = state
          .where((g) => g.id != groupId)
          .toList();
      return;
    }

    /// 🔥 Otherwise update group
    state = [
      for (final g in state)
        if (g.id == groupId)
          updatedGroup
        else
          g
    ];
  }




  /// ================= ADD TRANSACTION =================
  Future<void> addTransaction({
    required String groupId,
    required ExpenseTransaction transaction,
  }) async {
    state = [
      for (final group in state)
        if (group.id == groupId)
          group.copyWith(
            transactions: [...group.transactions, transaction],
            lifetimeTotal: group.lifetimeTotal + transaction.amount, // 👈 important
          )
        else
          group,
    ];
  }


  ///=============== UPDATE TRANSACTION =================
  Future<void> updateTransaction({
    required String groupId,
    required ExpenseTransaction updatedTx,
  }) async {
    state = state.map((group) {
      if (group.id != groupId) return group;

      final updatedList = group.transactions.map((tx) {
        return tx.id == updatedTx.id ? updatedTx : tx;
      }).toList();

      return group.copyWith(transactions: updatedList);
    }).toList();
  }


  ///=============== DELETE TRANSACTION =================
  Future<void> deleteTransaction({
    required String groupId,
    required String transactionId,
  }) async {
    state = state.map((group) {
      if (group.id != groupId) return group;

      final updatedList = group.transactions
          .where((tx) => tx.id != transactionId)
          .toList();

      return group.copyWith(transactions: updatedList);
    }).toList();
  }


  /// ================= MARK SETTLED =================
  Future<void> markSettled(String groupId) async {
    state = state.map((group) {
      if (group.id != groupId) return group;

      double totalAmount = 0;

      for (var tx in group.transactions) {

        // Skip previous settlements
        if (tx.isSettlement) continue;

        // Only count transactions after last settlement
        if (group.lastSettledAt != null &&
            !tx.createdAt.isAfter(group.lastSettledAt!)) {
          continue;
        }

        totalAmount += tx.amount;
      }

      // 🔥 Create settlement transaction with calculated total
      final settlementTx = ExpenseTransaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: "Group Settlement",
        amount: totalAmount, // ✅ CORRECT TOTAL HERE
        paidBy: "System",
        participants: group.members, // ✅ keep members
        createdAt: DateTime.now(),
        category: "Settlement",
        isSettlement: true,
      );

      return group.copyWith(
        lastSettledAt: DateTime.now(),
        transactions: [...group.transactions, settlementTx],
      );
    }).toList();
  }



  /// ================= CLEAR TRANSACTIONS =================
  Future<void> clearTransactions(String groupId) async {
    state = [
      for (final group in state)
        if (group.id == groupId)
          group.copyWith(
            transactions: [],
            lifetimeTotal: 0.0,
            lastSettledAt: null,
          )
        else
          group,
    ];
  }

  ///=============== RENAME GROUP ================
  Future<void> renameGroup({
    required String groupId,
    required String newName,
  }) async {
    final updated = await _repository.renameGroup(
      groupId: groupId,
      newName: newName,
    );

    if (updated == null) return;

    state = [
      for (final g in state)
        if (g.id == groupId) updated else g,
    ];
  }


}
