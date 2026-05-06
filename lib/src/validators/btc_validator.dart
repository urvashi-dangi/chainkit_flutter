import 'package:bs58/bs58.dart';
import 'package:crypto/crypto.dart';

/// Validates Bitcoin legacy, P2SH, SegWit, and Taproot addresses.
class BtcValidator {
  static const _bech32Checksum = 1;
  static const _bech32mChecksum = 0x2bc830a3;
  static const _bech32Charset = 'qpzry9x8gf2tvdw0s3jn54khce6mua7l';

  /// Returns `true` when [address] is a valid Bitcoin address.
  static bool isValid(String address) {
    address = address.trim();

    if (address.startsWith('1') || address.startsWith('3')) {
      return _validateBase58(address);
    }

    if (address.toLowerCase().startsWith('bc1') ||
        address.toLowerCase().startsWith('tb1')) {
      return _validateSegwit(address);
    }

    return false;
  }

  static bool _validateBase58(String address) {
    try {
      final decoded = base58.decode(address);

      if (decoded.length != 25) return false;

      final version = decoded.first;
      if (version != 0x00 && version != 0x05) return false;

      final payload = decoded.sublist(0, decoded.length - 4);
      final checksum = decoded.sublist(decoded.length - 4);

      final hash1 = sha256.convert(payload).bytes;
      final hash2 = sha256.convert(hash1).bytes;

      final calculatedChecksum = hash2.sublist(0, 4);

      return _listEquals(checksum, calculatedChecksum);
    } catch (_) {
      return false;
    }
  }

  static bool _validateSegwit(String address) {
    try {
      if (address.length > 90) return false;
      if (address.toLowerCase() != address &&
          address.toUpperCase() != address) {
        return false;
      }

      final normalized = address.toLowerCase();
      final separatorIndex = normalized.lastIndexOf('1');
      if (separatorIndex < 1 || separatorIndex + 7 > normalized.length) {
        return false;
      }

      final hrp = normalized.substring(0, separatorIndex);
      if (hrp != 'bc' && hrp != 'tb') return false;

      final data = normalized
          .substring(separatorIndex + 1)
          .split('')
          .map(_bech32Charset.indexOf)
          .toList();

      if (data.any((value) => value < 0) || data.length < 7) return false;

      final checksum = _polymod(_hrpExpand(hrp) + data);
      final payload = data.sublist(0, data.length - 6);
      if (payload.isEmpty) return false;

      final witnessVersion = payload.first;
      if (witnessVersion > 16) return false;

      final program = _convertBits(payload.sublist(1), 5, 8, false);
      if (program.length < 2 || program.length > 40) return false;
      if (witnessVersion == 0 && program.length != 20 && program.length != 32) {
        return false;
      }

      if (witnessVersion == 0) {
        return checksum == _bech32Checksum;
      }

      return checksum == _bech32mChecksum;
    } catch (_) {
      return false;
    }
  }

  static List<int> _convertBits(
    List<int> data,
    int fromBits,
    int toBits,
    bool pad,
  ) {
    var acc = 0;
    var bits = 0;
    final result = <int>[];
    final maxValue = (1 << toBits) - 1;
    final maxAcc = (1 << (fromBits + toBits - 1)) - 1;

    for (final value in data) {
      if (value < 0 || value >> fromBits != 0) {
        throw const FormatException('Invalid bit group');
      }
      acc = ((acc << fromBits) | value) & maxAcc;
      bits += fromBits;
      while (bits >= toBits) {
        bits -= toBits;
        result.add((acc >> bits) & maxValue);
      }
    }

    if (pad) {
      if (bits > 0) {
        result.add((acc << (toBits - bits)) & maxValue);
      }
    } else if (bits >= fromBits || ((acc << (toBits - bits)) & maxValue) != 0) {
      throw const FormatException('Invalid padding');
    }

    return result;
  }

  static int _polymod(List<int> values) {
    const generator = [
      0x3b6a57b2,
      0x26508e6d,
      0x1ea119fa,
      0x3d4233dd,
      0x2a1462b3,
    ];

    var checksum = 1;
    for (final value in values) {
      final top = checksum >> 25;
      checksum = (checksum & 0x1ffffff) << 5 ^ value;
      for (var i = 0; i < generator.length; i++) {
        if (((top >> i) & 1) == 1) {
          checksum ^= generator[i];
        }
      }
    }

    return checksum;
  }

  static List<int> _hrpExpand(String hrp) {
    return [
      ...hrp.codeUnits.map((codeUnit) => codeUnit >> 5),
      0,
      ...hrp.codeUnits.map((codeUnit) => codeUnit & 31),
    ];
  }

  static bool _listEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;

    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }

    return true;
  }
}
