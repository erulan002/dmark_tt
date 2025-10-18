class Validators {
  static bool isGtin13(String v) => RegExp(r'^\d{13}$').hasMatch(v);
}
