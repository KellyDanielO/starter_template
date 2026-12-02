class PasswordRule {
  final String label;
  final bool Function(String value) test;

  const PasswordRule(this.label, this.test);
}

class Validators {
  const Validators._();

  static final RegExp _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  static final List<PasswordRule> passwordRules = [
    PasswordRule('At least 8 characters', (v) => v.length >= 8),
    PasswordRule('One uppercase letter', (v) => v.contains(RegExp('[A-Z]'))),
    PasswordRule('One lowercase letter', (v) => v.contains(RegExp('[a-z]'))),
    PasswordRule('One number', (v) => v.contains(RegExp('[0-9]'))),
    PasswordRule(
      'One special character',
      (v) => v.contains(RegExp(r'[^A-Za-z0-9]')),
    ),
  ];

  static String? required(String value, String field) =>
      value.trim().isEmpty ? 'Enter your $field' : null;

  static String? selection(Object? value, String field) =>
      value == null ? 'Select your $field' : null;

  static String? email(String value) {
    final email = value.trim();
    if (email.isEmpty) return 'Enter your email address';
    if (!_email.hasMatch(email)) return 'Enter a valid email address';
    return null;
  }

  static String? phone(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return 'Enter your phone number';
    if (digits.length < 10 || digits.length > 11) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  static String? minLength(String value, String field, int min) {
    final text = value.trim();
    if (text.isEmpty) return 'Add the $field';
    if (text.length < min) {
      return 'Your $field must be at least $min characters';
    }
    return null;
  }

  static String? loginPassword(String value) =>
      value.isEmpty ? 'Enter your password' : null;

  static String? newPassword(String value) {
    if (value.isEmpty) return 'Create a password';
    if (!passwordRules.every((rule) => rule.test(value))) {
      return 'Password does not meet all the requirements';
    }
    return null;
  }

  static String? confirmPassword(String value, String password) {
    if (value.isEmpty) return 'Confirm your password';
    if (value != password) return 'Passwords do not match';
    return null;
  }

  static String? dateOfBirth(DateTime? value, {int minimumAge = 18}) {
    if (value == null) return 'Select your date of birth';
    final now = DateTime.now();
    final oldest = DateTime(now.year - minimumAge, now.month, now.day);
    if (value.isAfter(oldest)) {
      return 'You must be at least $minimumAge years old';
    }
    return null;
  }
}
