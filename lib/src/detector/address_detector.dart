import 'package:bs58/bs58.dart';
import '../enums/chain_type.dart';
import '../validators/eth_validator.dart';
import '../validators/btc_validator.dart';
import '../validators/bnb_validator.dart';

/// Detects the most likely chain for a supported address format.
class AddressDetector {
  /// Returns the detected [ChainType], or `null` when the address is unknown.
  ///
  /// Ethereum and BNB Smart Chain share the same `0x` address format, so valid
  /// `0x` addresses are detected as [ChainType.ethereum]. Use
  /// `AddressValidator.validate` with [ChainType.binance] when the user has
  /// explicitly selected BNB Smart Chain.
  static ChainType? detect(String address) {
    address = address.trim();

    // Ethereum and BNB Smart Chain use the same 0x address format.
    // Auto-detection cannot know the network from the address alone.
    if (address.startsWith('0x') && address.length == 42) {
      if (EthValidator.isValid(address)) {
        return ChainType.ethereum;
      }
    }

    if (address.toLowerCase().startsWith('bnb1') &&
        BnbValidator.isValid(address)) {
      return ChainType.binance;
    }

    if (_isBitcoinFormat(address)) {
      if (BtcValidator.isValid(address)) {
        return ChainType.bitcoin;
      }
    }

    if (_isSolana(address)) {
      return ChainType.solana;
    }

    return null;
  }

  static bool _isBitcoinFormat(String address) {
    return address.startsWith('1') ||
        address.startsWith('3') ||
        address.toLowerCase().startsWith('bc1') ||
        address.toLowerCase().startsWith('tb1');
  }

  static bool _isSolana(String address) {
    try {
      final decoded = base58.decode(address);
      return decoded.length == 32;
    } catch (_) {
      return false;
    }
  }
}
