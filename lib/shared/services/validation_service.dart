import "package:flutter_template/shared/const/app_reg_exp.dart";

class ValidationService {
  ValidationService._();

  /// Email validation
  /// Returns null if valid, error message if invalid
  static String? validateEmail(
    String? value, {
    String requiredMessage = "Email is required",
    String invalidMessage = "Please enter a valid email address",
  }) {
    if (value == null || value.trim().isEmpty) {
      return requiredMessage;
    }

    final trimmedValue = value.trim();

    if (!AppRegExp.emailBasic.hasMatch(trimmedValue)) {
      return invalidMessage;
    }

    return null;
  }

  /// Password validation
  /// Returns null if valid, error message if invalid
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }

    if (value.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }

  /// Password confirmation validation
  /// Returns null if valid, error message if invalid
  static String? validatePasswordConfirmation(String? value, String? password) {
    if (value == null || value.isEmpty) {
      return "Password confirmation is required";
    }

    if (value != password) {
      return "Passwords do not match";
    }

    return null;
  }

  /// Strong password validation
  /// Returns null if valid, error message if invalid
  static String? validateStrongPassword(
    String? value, {
    int minLength = 8,
    String requiredMessage = "Password is required",
    String minLengthMessage = "Password must be at least 8 characters",
    String uppercaseMessage = "Password must contain at least one uppercase letter",
    String lowercaseMessage = "Password must contain at least one lowercase letter",
    String digitMessage = "Password must contain at least one number",
    String specialCharMessage = "Password must contain at least one special character",
  }) {
    if (value == null || value.isEmpty) {
      return requiredMessage;
    }

    if (value.length < minLength) {
      return minLengthMessage;
    }

    // Check for at least one uppercase letter
    if (!AppRegExp.uppercaseLetter.hasMatch(value)) {
      return uppercaseMessage;
    }

    // Check for at least one lowercase letter
    if (!AppRegExp.lowercaseLetter.hasMatch(value)) {
      return lowercaseMessage;
    }

    // Check for at least one digit
    if (!AppRegExp.digit.hasMatch(value)) {
      return digitMessage;
    }

    // Check for at least one special character
    if (!AppRegExp.specialCharacter.hasMatch(value)) {
      return specialCharMessage;
    }

    return null;
  }

  /// Name validation
  /// Returns null if valid, error message if invalid
  static String? validateName(String? value, {String fieldName = "Name"}) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }

    final trimmedValue = value.trim();

    if (trimmedValue.length < 2) {
      return "$fieldName must be at least 2 characters";
    }

    if (trimmedValue.length > 50) {
      return "$fieldName must be less than 50 characters";
    }

    // Only allow letters, spaces, and common name characters
    if (!RegExp(r"^[a-zA-Z\s\-\'\.]+$").hasMatch(trimmedValue)) {
      return "$fieldName contains invalid characters";
    }

    return null;
  }

  /// Phone number validation
  /// Returns null if valid, error message if invalid
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Phone number is required";
    }

    final trimmedValue = value.trim().replaceAll(RegExp(r"[\s\-\(\)]"), "");

    // Check if it's all digits and has appropriate length
    if (!AppRegExp.numericPhone.hasMatch(trimmedValue)) {
      return "Please enter a valid phone number";
    }

    return null;
  }

  /// Phone number E.164 validation
  /// Returns null if valid, error message if invalid
  static String? validatePhoneE164(
    String? value, {
    bool isOptional = false,
    String requiredMessage = "Phone number is required",
    String invalidMessage = "Phone number must follow E.164 format",
  }) {
    if (value == null || value.trim().isEmpty) {
      return isOptional ? null : requiredMessage;
    }

    if (!AppRegExp.e164Phone.hasMatch(value.trim())) {
      return invalidMessage;
    }

    return null;
  }

  /// Required field validation
  /// Returns null if valid, error message if invalid
  static String? validateRequired(String? value, {String fieldName = "Field"}) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }
    return null;
  }

  /// Minimum length validation
  /// Returns null if valid, error message if invalid
  static String? validateMinLength(String? value, int minLength, {String fieldName = "Field"}) {
    if (value == null || value.isEmpty) {
      return "$fieldName is required";
    }

    if (value.length < minLength) {
      return "$fieldName must be at least $minLength characters";
    }

    return null;
  }

  /// Maximum length validation
  /// Returns null if valid, error message if invalid
  static String? validateMaxLength(String? value, int maxLength, {String fieldName = "Field"}) {
    if (value != null && value.length > maxLength) {
      return "$fieldName must be less than $maxLength characters";
    }

    return null;
  }

  /// URL validation
  /// Returns null if valid, error message if invalid
  static String? validateUrl(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "URL is required";
    }

    final urlRegex = RegExp(
      r"^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$",
    );

    if (!urlRegex.hasMatch(value.trim())) {
      return "Please enter a valid URL";
    }

    return null;
  }

  /// Numeric validation
  /// Returns null if valid, error message if invalid
  static String? validateNumeric(String? value, {String fieldName = "Field"}) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }

    if (double.tryParse(value.trim()) == null) {
      return "$fieldName must be a valid number";
    }

    return null;
  }

  /// Age validation
  /// Returns null if valid, error message if invalid
  static String? validateAge(String? value, {int minAge = 13, int maxAge = 120}) {
    if (value == null || value.trim().isEmpty) {
      return "Age is required";
    }

    final age = int.tryParse(value.trim());

    if (age == null) {
      return "Please enter a valid age";
    }

    if (age < minAge) {
      return "Age must be at least $minAge years";
    }

    if (age > maxAge) {
      return "Age must be less than $maxAge years";
    }

    return null;
  }

  /// Combine multiple validators
  /// Returns the first error message found, or null if all validators pass
  static String? combineValidators(String? value, List<String? Function(String?)> validators) {
    for (final validator in validators) {
      final result = validator(value);
      if (result != null) {
        return result;
      }
    }
    return null;
  }
}
