import 'dart:async';

import 'package:flutter/services.dart';

class FlutterSimCountryCodePlus {
  static const MethodChannel _channel =
      MethodChannel('flutter_sim_country_code_plus');

  static Future<String?> get simCountryCode async {
    final String? countryCode =
        await _channel.invokeMethod('getSimCountryCode');
    return countryCode;
  }
}
