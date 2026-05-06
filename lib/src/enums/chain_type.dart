/// Supported blockchain networks for address validation.
enum ChainType {
  /// Ethereum and compatible EIP-55 `0x` addresses.
  ethereum,

  /// Bitcoin mainnet and testnet address formats.
  bitcoin,

  /// Solana base58 public-key addresses.
  solana,

  /// Binance Smart Chain `0x` and Binance Chain BEP2 addresses.
  binance,
}
