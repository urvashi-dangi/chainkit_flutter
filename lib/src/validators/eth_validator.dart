import 'package:convert/convert.dart';
import 'package:web3dart/web3dart.dart';

/// Validates Ethereum `0x` addresses with EIP-55 checksum support.
class EthValidator {
  /// Returns `true` when [address] is a valid Ethereum address.
  static bool isValid(String address) {
    if (!RegExp(r'^0x[a-fA-F0-9]{40}$').hasMatch(address)) {
      return false;
    }

    final addr = address.replaceFirst('0x', '');

    if (addr == addr.toLowerCase() || addr == addr.toUpperCase()) {
      return true;
    }

    return _isValidChecksum(address);
  }

  static bool _isValidChecksum(String address) {
    final addr = address.replaceFirst('0x', '');

    // ✅ Convert hash bytes → hex string
    final hashBytes = keccakUtf8(addr.toLowerCase());
    final hash = hex.encode(hashBytes);

    for (int i = 0; i < addr.length; i++) {
      final char = addr[i];
      final hashChar = int.parse(hash[i], radix: 16);

      if (hashChar >= 8 && char.toUpperCase() != char) {
        return false;
      }
      if (hashChar < 8 && char.toLowerCase() != char) {
        return false;
      }
    }
    return true;
  }
}
