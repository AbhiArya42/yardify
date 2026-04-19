import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/expense_api_service.dart';
import '../../data/repositories/group_repository.dart';

final expenseApiProvider = Provider<ExpenseApiService>(
      (ref) => ExpenseApiService(
    baseUrl: 'https://api.bookingyard.in',
  ),
);

final groupRepositoryProvider = Provider<GroupRepository>(
      (ref) => GroupRepository(
    ref.read(expenseApiProvider),
  ),
);
