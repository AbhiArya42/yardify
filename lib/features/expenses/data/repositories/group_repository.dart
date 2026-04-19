import '../expense_api_service.dart';
import '../models/group_model.dart';

class GroupRepository {
  final ExpenseApiService _service;

  GroupRepository(this._service);

  /// ================= GET GROUPS =================
  List<GroupModel> getGroups() {
    return _service.getGroups();
  }

  /// ================= CREATE GROUP =================
  Future<GroupModel> createGroup({
    required String name,
    required String description,
    required List<String> members,
    required String adminId,
  }) {
    return _service.createGroup(
      name: name,
      description: description,
      members: members,
      adminId: adminId,
    );
  }

  /// ================= DELETE GROUP =================
  Future<void> deleteGroup(String id) {
    return _service.deleteGroup(id);
  }

  /// ================= INVITE MEMBER =================
  Future<GroupModel?> inviteMember({
    required String groupId,
    required String memberName,
  }) {
    return _service.inviteMember(
      groupId: groupId,
      memberName: memberName,
    );
  }

  /// ================= LEAVE GROUP =================
  Future<GroupModel?> leaveGroup({
    required String groupId,
    required String memberName,
    String? newAdminId,
  }) {
    return _service.leaveGroup(
      groupId: groupId,
      memberName: memberName,
      newAdminId: newAdminId,
    );
  }


  /// ================= ADD TRANSACTION =================
  Future<GroupModel?> addTransaction({
    required String groupId,
    required ExpenseTransaction transaction,
  }) {
    return _service.addTransaction(
      groupId: groupId,
      transaction: transaction,
    );
  }

  ///=============== RENAME GROUP ================
  Future<GroupModel?> renameGroup({
    required String groupId,
    required String newName,
  }) {
    return _service.renameGroup(
      groupId: groupId,
      newName: newName,
    );
  }


}
