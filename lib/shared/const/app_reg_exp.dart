class AppRegExp {
  AppRegExp._();

  static final RegExp emailBasic = RegExp(r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$");
  static final RegExp uppercaseLetter = RegExp(r"[A-Z]");
  static final RegExp lowercaseLetter = RegExp(r"[a-z]");
  static final RegExp digit = RegExp(r"\d");
  static final RegExp specialCharacter = RegExp(r'[!@#\$%^&*(),.?":{}|<>]');
  static final RegExp e164Phone = RegExp(r"^\+[1-9]\d{1,14}$");
  static final RegExp numericPhone = RegExp(r"^[0-9]{10,15}$");
}
