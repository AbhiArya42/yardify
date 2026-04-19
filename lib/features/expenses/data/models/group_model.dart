class GroupModel {
  final String id;
  final String name;
  final String description;
  final List<String> members;
  final String adminId;
  final DateTime createdAt;
  final DateTime? lastSettledAt;
  final double lifetimeTotal;



  /// ✅ NEW FIELD
  final List<ExpenseTransaction> transactions;

  const GroupModel({
    required this.id,
    required this.name,
    required this.description,
    required this.members,
    required this.adminId,
    required this.createdAt,
    required this.transactions,
    this.lastSettledAt,
    required this.lifetimeTotal,

  });

  GroupModel copyWith({
    String? id,
    String? name,
    String? description,
    List<String>? members,
    String? adminId,
    DateTime? createdAt,
    DateTime? lastSettledAt,
    List<ExpenseTransaction>? transactions,
    double? lifetimeTotal,

  }) {
    return GroupModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      members: members ?? this.members,
      adminId: adminId ?? this.adminId,
      createdAt: createdAt ?? this.createdAt,
      transactions: transactions ?? this.transactions,
      lastSettledAt: lastSettledAt ?? this.lastSettledAt,
      lifetimeTotal: lifetimeTotal ?? this.lifetimeTotal,


    );
  }
}

//////////////////////////////////////////////////////////////////
/// ================= TRANSACTION MODEL =================
//////////////////////////////////////////////////////////////////

class ExpenseTransaction {
  final String id;
  final String title;
  final double amount;
  final String paidBy;
  final List<String> participants;
  final DateTime createdAt;
  final String category;
  final bool isSettlement;


  ExpenseTransaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.paidBy,
    required this.participants,
    required this.createdAt,
    required this.category,
    this.isSettlement = false,
  });

}
