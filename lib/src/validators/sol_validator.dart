class SolValidator {
  static final _regex = RegExp(r'^[1-9A-HJ-NP-Za-km-z]{32,44}$');

  static bool isValid(String address) {
    return _regex.hasMatch(address);
  }
}