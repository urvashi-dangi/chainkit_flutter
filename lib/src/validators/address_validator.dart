import '../enums/chain_type.dart';
import 'bnb_validator.dart';
import 'btc_validator.dart';
import 'eth_validator.dart';
import 'sol_validator.dart';

class AddressValidator {
  static bool validate({
    required String address,
    required ChainType chain,
  }) {
    switch (chain) {
      case ChainType.ethereum:
        return EthValidator.isValid(address);

      case ChainType.bitcoin:
        return BtcValidator.isValid(address);

      case ChainType.solana:
        return SolValidator.isValid(address);

      case ChainType.binance:
        return BnbValidator.isValid(address);
    }
  }
}