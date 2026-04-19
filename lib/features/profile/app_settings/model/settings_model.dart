class SettingsModel {
  final String language;
  final bool push;
  final bool email;
  final bool sms;
  final bool promo;

  SettingsModel({
    required this.language,
    required this.push,
    required this.email,
    required this.sms,
    required this.promo,
  });

  SettingsModel copyWith({
    String? language,
    bool? push,
    bool? email,
    bool? sms,
    bool? promo,
  }) {
    return SettingsModel(
      language: language ?? this.language,
      push: push ?? this.push,
      email: email ?? this.email,
      sms: sms ?? this.sms,
      promo: promo ?? this.promo,
    );
  }
}