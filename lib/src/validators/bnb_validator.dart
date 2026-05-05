class BnbValidator {
  static bool isValid(String address) {
    return address.startsWith('0x') && address.length == 42;
  }
}