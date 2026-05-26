import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/help_support_repository.dart';

final helpSupportRepositoryProvider =
Provider((ref) => HelpSupportRepository());

final faqProvider =
FutureProvider<List<Map<String, String>>>((ref) async {

  final repo = ref.read(helpSupportRepositoryProvider);

  return repo.fetchFAQs();
});

final helpSupportControllerProvider =
StateNotifierProvider<HelpSupportController, bool>((ref) {

  final repo = ref.read(helpSupportRepositoryProvider);

  return HelpSupportController(repo);
});

class HelpSupportController extends StateNotifier<bool> {

  final HelpSupportRepository repo;

  HelpSupportController(this.repo) : super(false);

  Future<void> sendMessage({
    required String name,
    required String email,
    required String message,
  }) async {

    state = true;

    await repo.sendMessage(
      name: name,
      email: email,
      message: message,
    );

    state = false;
  }
}