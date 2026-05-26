import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/address_model.dart';
import '../data/repositories/address_repository.dart';

final addressRepositoryProvider =
Provider((ref) => AddressRepository());

final addressListProvider =
StateNotifierProvider<AddressController, List<AddressModel>>(
        (ref) {
      final repo = ref.read(addressRepositoryProvider);
      return AddressController(repo);
    });

class AddressController extends StateNotifier<List<AddressModel>> {

  final AddressRepository repo;

  AddressController(this.repo) : super([]);

  Future<void> load() async {
    state = await repo.fetchAddresses();
  }

  Future<void> add(AddressModel address) async {

    // instantly update UI
    state = [...state, address];

    try {
      await repo.addAddress(address);
    } catch (e) {

      // rollback if api fails
      state = state.where((a) => a.id != address.id).toList();
      rethrow;
    }
  }

  Future<void> delete(String id) async {

    final removed =
    state.firstWhere((a) => a.id == id);

    state = state.where((a) => a.id != id).toList();

    try {
      await repo.deleteAddress(id);
    } catch (e) {

      // rollback
      state = [...state, removed];
      rethrow;
    }
  }

  Future<void> setDefault(String id) async {

    state = state.map((a) {
      return AddressModel(
        id: a.id,
        label: a.label,
        address: a.address,
        type: a.type,
        isDefault: a.id == id,
      );
    }).toList();

    await repo.setDefault(id);
  }
}