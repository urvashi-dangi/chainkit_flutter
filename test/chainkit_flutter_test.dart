import 'package:flutter_test/flutter_test.dart';
import 'package:chainkit_flutter/chainkit_flutter.dart';

void main() {
  group('AddressDetector', () {
    test('detects Ethereum for ambiguous EVM addresses', () {
      final chain = AddressDetector.detect(
        '0x742d35Cc6634C0532925a3b844Bc454e4438f44e',
      );

      expect(chain, ChainType.ethereum);
    });

    test('detects Bitcoin legacy addresses', () {
      final chain = AddressDetector.detect(
        '1BoatSLRHtKNngkdXEeobR76b53LETtpyT',
      );

      expect(chain, ChainType.bitcoin);
    });

    test('detects Bitcoin native SegWit addresses', () {
      final chain = AddressDetector.detect(
        'bc1qqqqsyqcyq5rqwzqfpg9scrgwpugpzysn4v0345',
      );

      expect(chain, ChainType.bitcoin);
    });

    test('detects Binance BEP2 addresses', () {
      final chain = AddressDetector.detect(
        'bnb1grpf0955h0ykzq3ar5nmum7y6gdfl6lxfn46h2',
      );

      expect(chain, ChainType.binance);
    });

    test('detects Solana system program address', () {
      final chain = AddressDetector.detect(
        '11111111111111111111111111111111',
      );

      expect(chain, ChainType.solana);
    });
  });

  group('AddressValidator', () {
    test('validates Ethereum checksummed addresses', () {
      expect(
        AddressValidator.validate(
          address: '0x742d35Cc6634C0532925a3b844Bc454e4438f44e',
          chain: ChainType.ethereum,
        ),
        true,
      );
    });

    test('rejects Ethereum addresses with bad checksum casing', () {
      expect(
        AddressValidator.validate(
          address: '0x742d35Cc6634C0532925a3b844Bc454e4438f44E',
          chain: ChainType.ethereum,
        ),
        false,
      );
    });

    test('validates BNB Smart Chain EVM addresses explicitly', () {
      expect(
        AddressValidator.validate(
          address: '0x742d35Cc6634C0532925a3b844Bc454e4438f44e',
          chain: ChainType.binance,
        ),
        true,
      );
    });

    test('validates Binance BEP2 addresses', () {
      expect(
        AddressValidator.validate(
          address: 'bnb1grpf0955h0ykzq3ar5nmum7y6gdfl6lxfn46h2',
          chain: ChainType.binance,
        ),
        true,
      );
    });

    test('validates Bitcoin legacy addresses', () {
      expect(
        AddressValidator.validate(
          address: '1BoatSLRHtKNngkdXEeobR76b53LETtpyT',
          chain: ChainType.bitcoin,
        ),
        true,
      );
    });

    test('validates Bitcoin P2SH addresses', () {
      expect(
        AddressValidator.validate(
          address: '3J98t1WpEZ73CNmQviecrnyiWrnqRhWNLy',
          chain: ChainType.bitcoin,
        ),
        true,
      );
    });

    test('validates Bitcoin SegWit v0 addresses', () {
      expect(
        AddressValidator.validate(
          address: 'bc1qqqqsyqcyq5rqwzqfpg9scrgwpugpzysn4v0345',
          chain: ChainType.bitcoin,
        ),
        true,
      );
    });

    test('validates Bitcoin Taproot addresses', () {
      expect(
        AddressValidator.validate(
          address:
              'bc1pqypqxpq9qcrsszg2pvxq6rs0zqg3yyc5z5tpwxqergd3c8g7rusqwk0jyn',
          chain: ChainType.bitcoin,
        ),
        true,
      );
    });

    test('rejects Bitcoin addresses with invalid checksums', () {
      expect(
        AddressValidator.validate(
          address: '1BoatSLRHtKNngkdXEeobR76b53LETtpyX',
          chain: ChainType.bitcoin,
        ),
        false,
      );

      expect(
        AddressValidator.validate(
          address: 'bc1qw508d6qejxtdg4y5r3zarvary0c5xw7kygt080',
          chain: ChainType.bitcoin,
        ),
        false,
      );
    });

    test('validates Solana 32-byte base58 addresses', () {
      expect(
        AddressValidator.validate(
          address: '11111111111111111111111111111111',
          chain: ChainType.solana,
        ),
        true,
      );
    });

    test('rejects invalid Solana addresses', () {
      expect(
        AddressValidator.validate(
          address: '12345',
          chain: ChainType.solana,
        ),
        false,
      );

      expect(
        AddressValidator.validate(
          address: 'O0Il',
          chain: ChainType.solana,
        ),
        false,
      );
    });

    test('validateAuto returns true for supported detectable addresses', () {
      expect(
        ChainKit.validateAuto(
          'bc1qqqqsyqcyq5rqwzqfpg9scrgwpugpzysn4v0345',
        ),
        true,
      );

      expect(
        ChainKit.validateAuto(
          'bnb1grpf0955h0ykzq3ar5nmum7y6gdfl6lxfn46h2',
        ),
        true,
      );
    });
  });
}
