class SecurityRepository {

  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {

    await Future.delayed(const Duration(seconds: 1));

    // TODO API CALL
  }

  Future<void> deleteAccount() async {

    await Future.delayed(const Duration(seconds: 1));

    // TODO API CALL
  }

}