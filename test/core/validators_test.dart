import 'package:flutter_test/flutter_test.dart';
import 'package:starter_code/core/helpers/validators.dart';

void main() {
  test('email', () {
    expect(Validators.email(''), 'Enter your email address');
    expect(Validators.email('nope'), 'Enter a valid email address');
    expect(Validators.email(' ada@example.com '), isNull);
  });

  test('new password must meet every rule', () {
    expect(Validators.newPassword('short'), isNotNull);
    expect(Validators.newPassword('Demo1234!'), isNull);
  });

  test('confirm password must match', () {
    expect(Validators.confirmPassword('a', 'b'), 'Passwords do not match');
    expect(Validators.confirmPassword('a', 'a'), isNull);
  });
}
