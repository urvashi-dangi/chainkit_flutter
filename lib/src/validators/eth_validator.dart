class EthValidator {
  static final _regex = RegExp(r'^0x[a-fA-F0-9]{40}$');

  static bool isValid(String address) {
    return _regex.hasMatch(address);
  }
}