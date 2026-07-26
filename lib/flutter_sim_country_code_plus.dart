import 'dart:async';

import 'package:flutter/services.dart';

/// Reads the ISO country code from the device's SIM card.
///
/// The SIM country is often a more reliable region signal than the system
/// locale, which only reflects the phone's language setting.
class FlutterSimCountryCodePlus {
  static const MethodChannel _channel =
      MethodChannel('flutter_sim_country_code_plus');

  /// The ISO 3166-1 alpha-2 country code of the SIM (e.g. `US`), or `null`
  /// when there is no SIM or the country cannot be determined.
  ///
  /// Android returns an upper-case value; iOS returns the raw
  /// `CTCarrier.isoCountryCode`. On iOS 16+ this may be `null` because Apple
  /// deprecated `CTCarrier` with no public replacement.
  ///
  /// Throws a [PlatformException] if the platform reports an error.
  static Future<String?> get simCountryCode async {
    final String? countryCode =
        await _channel.invokeMethod('getSimCountryCode');
    return countryCode;
  }
}
