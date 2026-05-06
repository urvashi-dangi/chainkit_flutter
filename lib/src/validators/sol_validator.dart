import 'package:bs58/bs58.dart';

/// Validates Solana base58-encoded 32-byte public-key addresses.
class SolValidator {
  /// Returns `true` when [address] decodes to a 32-byte Solana public key.
  static bool isValid(String address) {
    address = address.trim();

    try {
      final decoded = base58.decode(address);
      return decoded.length == 32;
    } catch (_) {
      return false;
    }
  }
}
