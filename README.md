# ChainKit Flutter

A lightweight multi-chain toolkit for Flutter.

## Features
- Ethereum address validation
- Bitcoin address validation
- Solana address validation
- Binance address validation

## Usage

```dart
final isValid = AddressValidator.validate(
  address: "0x...",
  chain: ChainType.ethereum,
);