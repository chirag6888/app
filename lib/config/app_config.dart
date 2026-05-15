// lib/config/app_config.dart
import 'package:flutter/foundation.dart' show kIsWeb;

class AppConfig {
  // ⭐ USE THE SAME IP AS YOUR VENDOR APP
  static const String computerIp = '192.168.29.196';  // <-- UPDATE THIS to match your vendor app's IP
  static const String port = '8000';
  
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:$port';
    } else {
      return 'http://$computerIp:$port';
    }
  }
}