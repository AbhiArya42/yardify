import 'package:uuid/uuid.dart';
import 'models/group_model.dart';

class ExpenseApiService {
  final String baseUrl;
  final List<GroupModel> _groups = [];
  final _uuid = const Uuid();

  ExpenseApiService({
    required this.baseUrl,
  });

  /// ================= GET GROUPS =================
  List<GroupModel> getGroups() {
    return List.unmodifiable(_groups);
  }

  /// ================= CREATE GROUP =================
  Future<GroupModel> createGroup({
    required String name,
    required String description,
    required List<String> members,
    required String adminId,
  }) async {
    final group = GroupModel(
      id: _uuid.v4(),
      name: name,
      description: description,
      members: members,
      adminId: adminId,
      createdAt: DateTime.now(),
      transactions: [],
      lifetimeTotal: 0.0,
      lastSettledAt: null,

    );


    _groups.add(group);
    return group;
  }

  /// ================= DELETE GROUP =================
  Future<void> deleteGroup(String id) async {
    _groups.removeWhere((g) => g.id == id);
  }

  /// ================= INVITE MEMBER =================
  Future<GroupModel?> inviteMember({
    required String groupId,
    required String memberName,
  }) async {
    final index = _groups.indexWhere((g) => g.id == groupId);
    if (index == -1) return null;

    final updated = _groups[index].copyWith(
      members: [..._groups[index].members, memberName],
    );

    _groups[index] = updated;
    return updated;
  }

  /// ================= LEAVE GROUP =================
  Future<GroupModel?> leaveGroup({
    required String groupId,
    required String memberName,
    String? newAdminId,
  }) async {

    final index = _groups.indexWhere((g) => g.id == groupId);
    if (index == -1) return null;

    final group = _groups[index];

    final updatedMembers =
    group.members.where((m) => m != memberName).toList();

    /// If no members left → delete group
    if (updatedMembers.isEmpty) {
      _groups.removeAt(index);
      return null;
    }

    /// Handle admin transfer
    final updatedAdminId =
    group.adminId == memberName
        ? newAdminId ?? updatedMembers.first
        : group.adminId;

    final updatedGroup = group.copyWith(
      members: updatedMembers,
      adminId: updatedAdminId,
    );

    _groups[index] = updatedGroup;

    return updatedGroup;
  }



  ///=================== ADD TRANSACTION ================
  Future<GroupModel?> addTransaction({
    required String groupId,
    required ExpenseTransaction transaction,
  }) async {
    final index = _groups.indexWhere((g) => g.id == groupId);
    if (index == -1) return null;

    final updated = _groups[index].copyWith(
      transactions: [
        ..._groups[index].transactions,
        transaction,
      ],
      lifetimeTotal:
      _groups[index].lifetimeTotal + transaction.amount, // ✅ IMPORTANT
    );


    _groups[index] = updated;
    return updated;
  }
  /// ================= RENAME GROUP =================
  Future<GroupModel?> renameGroup({
    required String groupId,
    required String newName,
  }) async {
    final index = _groups.indexWhere((g) => g.id == groupId);
    if (index == -1) return null;

    final updated = _groups[index].copyWith(
      name: newName,
    );

    _groups[index] = updated;
    return updated;
  }


  /// ================= CLEAR TRANSACTIONS =================
  Future<GroupModel?> clearTransactions(String groupId) async {
    final index = _groups.indexWhere((g) => g.id == groupId);
    if (index == -1) return null;

    final updated = _groups[index].copyWith(
      transactions: [],
      lifetimeTotal: 0.0,
      lastSettledAt: null,
    );

    _groups[index] = updated;
    return updated;
  }



}
