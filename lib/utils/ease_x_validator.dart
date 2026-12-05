class EaseXValidator {
  static String? validateEmptyText(String? fieldName, String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required.';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required.';
    }

    // Enhanced email validation regex
    final emailRegExp = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegExp.hasMatch(value)) {
      return 'Invalid email address.';
    }

    return null;
  }

  static String? validatePassword(
    String? value, {
    int minLength = 6,
    bool requireUppercase = true,
    bool requireLowercase = true,
    bool requireNumbers = true,
    bool requireSpecialChars = false,
  }) {
    if (value == null || value.isEmpty) {
      return 'Password is required.';
    }

    // Check for minimum password length
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters long.';
    }

    // Check for uppercase letters
    if (requireUppercase && !value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter.';
    }

    // Check for lowercase letters
    if (requireLowercase && !value.contains(RegExp(r'[a-z]'))) {
      return 'Password must contain at least one lowercase letter.';
    }

    // Check for numbers
    if (requireNumbers && !value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one number.';
    }

    // Check for special characters
    if (requireSpecialChars &&
        !value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character.';
    }

    return null;
  }

  static String? validatePhoneNumber(
    String? value, {
    String countryCode = 'US',
    bool allowInternational = false,
  }) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required.';
    }

    // Remove common formatting characters
    String cleanNumber = value.replaceAll(RegExp(r'[\s\-\(\)]'), '');

    if (allowInternational) {
      // International phone validation (supports + country code)
      final internationalRegExp = RegExp(r'^\+?[1-9]\d{1,14}$');
      if (!internationalRegExp.hasMatch(cleanNumber)) {
        return 'Invalid international phone number format.';
      }
    } else {
      // Country-specific validation
      switch (countryCode.toUpperCase()) {
        case 'US':
          final usRegExp = RegExp(r'^\d{10}$');
          if (!usRegExp.hasMatch(cleanNumber)) {
            return 'Invalid US phone number format (10 digits required).';
          }
          break;
        case 'UK':
          final ukRegExp = RegExp(r'^\d{10,11}$');
          if (!ukRegExp.hasMatch(cleanNumber)) {
            return 'Invalid UK phone number format.';
          }
          break;
        default:
          final generalRegExp = RegExp(r'^\d{8,15}$');
          if (!generalRegExp.hasMatch(cleanNumber)) {
            return 'Invalid phone number format.';
          }
      }
    }

    return null;
  }

  /// Validate URL
  static String? validateURL(String? value) {
    if (value == null || value.isEmpty) {
      return 'URL is required.';
    }

    final urlRegExp = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$',
    );

    if (!urlRegExp.hasMatch(value)) {
      return 'Invalid URL format.';
    }

    return null;
  }

  /// Validate credit card number
  static String? validateCreditCard(String? value) {
    if (value == null || value.isEmpty) {
      return 'Credit card number is required.';
    }

    // Remove spaces and dashes
    String cleanNumber = value.replaceAll(RegExp(r'[\s-]'), '');

    // Check if it contains only digits
    if (!RegExp(r'^\d+$').hasMatch(cleanNumber)) {
      return 'Credit card number should contain only digits.';
    }

    // Check length (typically 13-19 digits)
    if (cleanNumber.length < 13 || cleanNumber.length > 19) {
      return 'Invalid credit card number length.';
    }

    // Luhn algorithm validation
    if (!_luhnCheck(cleanNumber)) {
      return 'Invalid credit card number.';
    }

    return null;
  }

  /// Validate credit card expiry date (MM/YY format)
  static String? validateExpiryDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Expiry date is required.';
    }

    final expiryRegExp = RegExp(r'^(0[1-9]|1[0-2])\/\d{2}$');
    if (!expiryRegExp.hasMatch(value)) {
      return 'Invalid expiry date format (MM/YY).';
    }

    final parts = value.split('/');
    final month = int.parse(parts[0]);
    final year = int.parse(parts[1]) + 2000;
    final now = DateTime.now();

    if (year < now.year || (year == now.year && month < now.month)) {
      return 'Card has expired.';
    }

    return null;
  }

  /// Validate CVV/CVC
  static String? validateCVV(String? value) {
    if (value == null || value.isEmpty) {
      return 'CVV is required.';
    }

    final cvvRegExp = RegExp(r'^\d{3,4}$');
    if (!cvvRegExp.hasMatch(value)) {
      return 'Invalid CVV format (3 or 4 digits).';
    }

    return null;
  }

  /// Validate age
  static String? validateAge(int? age, {int min = 18, int max = 120}) {
    if (age == null) {
      return 'Age is required.';
    }

    if (age < min) {
      return 'You must be at least $min years old.';
    }

    if (age > max) {
      return 'Please enter a valid age.';
    }

    return null;
  }

  /// Validate username
  static String? validateUsername(
    String? value, {
    int minLength = 3,
    int maxLength = 20,
  }) {
    if (value == null || value.isEmpty) {
      return 'Username is required.';
    }

    if (value.length < minLength) {
      return 'Username must be at least $minLength characters long.';
    }

    if (value.length > maxLength) {
      return 'Username must not exceed $maxLength characters.';
    }

    // Allow only letters, numbers, underscores, and hyphens
    final usernameRegExp = RegExp(r'^[a-zA-Z0-9_-]+$');
    if (!usernameRegExp.hasMatch(value)) {
      return 'Username can only contain letters, numbers, underscores, and hyphens.';
    }

    return null;
  }

  /// Validate postal code
  static String? validatePostalCode(
    String? value, {
    String countryCode = 'US',
  }) {
    if (value == null || value.isEmpty) {
      return 'Postal code is required.';
    }

    RegExp postalCodeRegExp;

    switch (countryCode.toUpperCase()) {
      case 'US':
        postalCodeRegExp = RegExp(r'^\d{5}(-\d{4})?$');
        break;
      case 'UK':
        postalCodeRegExp = RegExp(r'^[A-Z]{1,2}[0-9][A-Z0-9]? ?[0-9][A-Z]{2}$');
        break;
      case 'CA':
        postalCodeRegExp = RegExp(r'^[A-Z]\d[A-Z] ?\d[A-Z]\d$');
        break;
      default:
        postalCodeRegExp = RegExp(r'^[A-Z0-9\s-]{3,10}$');
    }

    if (!postalCodeRegExp.hasMatch(value.toUpperCase())) {
      return 'Invalid postal code format for $countryCode.';
    }

    return null;
  }

  /// Validate numeric input
  static String? validateNumber(
    String? value, {
    double? min,
    double? max,
    bool allowDecimals = true,
  }) {
    if (value == null || value.isEmpty) {
      return 'This field is required.';
    }

    final numberRegExp = allowDecimals
        ? RegExp(r'^-?\d*\.?\d+$')
        : RegExp(r'^-?\d+$');

    if (!numberRegExp.hasMatch(value)) {
      return 'Please enter a valid number.';
    }

    final number = double.tryParse(value);
    if (number == null) {
      return 'Invalid number format.';
    }

    if (min != null && number < min) {
      return 'Value must be at least $min.';
    }

    if (max != null && number > max) {
      return 'Value must not exceed $max.';
    }

    return null;
  }

  /// Luhn algorithm for credit card validation
  static bool _luhnCheck(String cardNumber) {
    int sum = 0;
    bool alternate = false;

    for (int i = cardNumber.length - 1; i >= 0; i--) {
      int digit = int.parse(cardNumber[i]);

      if (alternate) {
        digit *= 2;
        if (digit > 9) {
          digit = (digit % 10) + 1;
        }
      }

      sum += digit;
      alternate = !alternate;
    }

    return sum % 10 == 0;
  }
}
