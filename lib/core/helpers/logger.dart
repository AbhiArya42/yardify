import 'dart:developer' as dev;
import '../config/app_config.dart';

class Logger {
  static void d(String message) {
    if (AppConfig.enableLogs) {
      dev.log('⚙️ [DEBUG] $message', name: AppConfig.appName);
    }
  }

  static void e(String message, [Object? error, StackTrace? stack]) {
    if (AppConfig.enableLogs) {
      dev.log('🚨 [ERROR] $message', name: AppConfig.appName, error: error, stackTrace: stack);
    }
  }
}
