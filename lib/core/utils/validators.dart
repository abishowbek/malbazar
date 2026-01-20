class Validators {
  static String? requiredField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '';
    }
    return null;
  }
}
