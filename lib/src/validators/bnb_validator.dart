import 'package:bech32/bech32.dart';

import 'eth_validator.dart';

/// Validates Binance Smart Chain and Binance Chain BEP2 addresses.
class BnbValidator {
  /// Returns `true` for valid BNB Smart Chain `0x` or BEP2 `bnb1` addresses.
  static bool isValid(String address) {
    address = address.trim();

    if (address.toLowerCase().startsWith('bnb1')) {
      return _isValidBep2Address(address);
    }

    return EthValidator.isValid(address);
  }

  static bool _isValidBep2Address(String address) {
    try {
      final decoded = Bech32Decoder().convert(address);
      return decoded.hrp == 'bnb' && decoded.data.length == 32;
    } catch (_) {
      return false;
    }
  }
}
