class BtcValidator {
  static final _regex = RegExp(
    r'^(1|3|bc1)[a-zA-Z0-9]{25,39}$',
  );

  static bool isValid(String address) {
    return _regex.hasMatch(address);
  }
}