import 'package:flutter_test/flutter_test.dart';
import 'package:chainkit_flutter/chainkit_flutter.dart';

void main() {
  test('Ethereum valid address', () {
    final result = AddressValidator.validate(
      address: '0x742d35Cc6634C0532925a3b844Bc454e4438f44e',
      chain: ChainType.ethereum,
    );

    expect(result, true);
  });

  test('Invalid Ethereum address', () {
    final result = AddressValidator.validate(
      address: '0x123',
      chain: ChainType.ethereum,
    );

    expect(result, false);
  });
}