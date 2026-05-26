class AddressModel {
  final String id;
  final String label;
  final String address;
  final String type;
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.label,
    required this.address,
    required this.type,
    this.isDefault = false,
  });

  AddressModel copyWith({
    String? label,
    String? address,
    String? type,
    bool? isDefault,
  }) {
    return AddressModel(
      id: id,
      label: label ?? this.label,
      address: address ?? this.address,
      type: type ?? this.type,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}