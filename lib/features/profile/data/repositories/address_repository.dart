import '../models/address_model.dart';

class AddressRepository {

  final List<AddressModel> _addresses = [];

  Future<List<AddressModel>> fetchAddresses() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _addresses;
  }

  Future<void> addAddress(AddressModel address) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _addresses.add(address);
  }

  Future<void> deleteAddress(String id) async {
    _addresses.removeWhere((e) => e.id == id);
  }

  Future<void> setDefault(String id) async {
    for (var i = 0; i < _addresses.length; i++) {
      _addresses[i] = _addresses[i].copyWith(
        isDefault: _addresses[i].id == id,
      );
    }
  }
}