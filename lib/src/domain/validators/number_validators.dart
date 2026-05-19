class NumberValidators {
  static bool positive(double value) => value > 0;

  static bool positiveInt(int value) => value > 0;

  static bool validDateTime(DateTime? value) => value != null;
}
