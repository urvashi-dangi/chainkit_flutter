import 'package:chainkit_flutter/chainkit_flutter.dart';

/// Convenience APIs for common address validation flows.
class ChainKit {
  /// Returns `true` when [address] can be detected and validated.
  static bool validateAuto(String address) {
    final chain = AddressDetector.detect(address);
    if (chain == null) return false;

    return AddressValidator.validate(
      address: address,
      chain: chain,
    );
  }
}
