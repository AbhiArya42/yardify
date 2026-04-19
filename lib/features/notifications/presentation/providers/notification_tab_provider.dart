import 'package:flutter_riverpod/flutter_riverpod.dart';

enum NotificationTab { all, unread, bookings, promos }

final notificationTabProvider =
StateProvider<NotificationTab>((ref) => NotificationTab.all);
