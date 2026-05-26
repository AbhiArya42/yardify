import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/security_repository.dart';

final securityRepositoryProvider =
Provider((ref) => SecurityRepository());

final securityProvider =
StateNotifierProvider<SecurityController, bool>((ref) {

  final repo = ref.read(securityRepositoryProvider);

  return SecurityController(repo);

});

class SecurityController extends StateNotifier<bool> {

  final SecurityRepository repo;

  SecurityController(this.repo) : super(false);

  Future<void> changePassword({
    required String current,
    required String newPass,
  }) async {

    state = true;

    await repo.changePassword(
      currentPassword: current,
      newPassword: newPass,
    );

    state = false;
  }

  Future<void> deleteAccount() async {

    state = true;

    await repo.deleteAccount();

    state = false;
  }

}