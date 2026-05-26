import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/settings_model.dart';

final settingsProvider =
StateNotifierProvider<SettingsController, SettingsModel>((ref) {
  return SettingsController();
});

class SettingsController extends StateNotifier<SettingsModel> {
  SettingsController()
      : super(SettingsModel(
    language: "English (English)",
    push: true,
    email: true,
    sms: true,
    promo: true,
  ));

  void setLanguage(String lang) {
    state = state.copyWith(language: lang);
  }

  void togglePush(bool v) {
    state = state.copyWith(push: v);
  }

  void toggleEmail(bool v) {
    state = state.copyWith(email: v);
  }

  void toggleSms(bool v) {
    state = state.copyWith(sms: v);
  }

  void togglePromo(bool v) {
    state = state.copyWith(promo: v);
  }
}