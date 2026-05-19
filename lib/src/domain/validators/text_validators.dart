class TextValidators {
  static bool requiredText(String value) => value.isNotEmpty;

  static bool trimmedNonEmpty(String value) => value.trim().isNotEmpty;
}
