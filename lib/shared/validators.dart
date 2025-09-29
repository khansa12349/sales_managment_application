class Validators {
  // Validate general field, optional isNumeric
  static String? fieldValidator(String? value,
      {String fieldName = 'Field', bool isNumeric = false}) {
    if (value == null || value.isEmpty) {
      return 'Please enter $fieldName';
    }
    if (isNumeric && int.tryParse(value) == null) {
      return '$fieldName must be a number';
    }
    return null;
  }

  // Validate password
  static String? passwordValidator(String? value, {int minLength = 4}) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }
}
