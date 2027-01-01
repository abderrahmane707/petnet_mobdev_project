// Protects sign-in and sign-up validation rules (email, password, name,
// wilaya, and role) shared across login, signup, and AuthRepository.

import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/auth/data/auth_validators.dart';

void main() {
  group('validateAuthEmail', () {
    test('rejects empty and whitespace-only email', () {
      expect(validateAuthEmail(null), 'email');
      expect(validateAuthEmail(''), 'email');
      expect(validateAuthEmail('   '), 'email');
    });

    test('rejects malformed email addresses', () {
      expect(validateAuthEmail('not-an-email'), 'email_bad');
      expect(validateAuthEmail('missing@domain'), 'email_bad');
      expect(validateAuthEmail('@example.com'), 'email_bad');
      expect(validateAuthEmail('a b@example.com'), 'email_bad');
      expect(isValidAuthEmail('bad@'), isFalse);
    });

    test('accepts valid email addresses including surrounding spaces', () {
      expect(validateAuthEmail('amina@petnet.dz'), isNull);
      expect(validateAuthEmail('  user.name+1@gmail.com  '), isNull);
      expect(isValidAuthEmail('owner@example.org'), isTrue);
    });
  });

  group('validateAuthPassword', () {
    test('rejects empty password in both sign-in and sign-up modes', () {
      expect(validateAuthPassword(null), 'password');
      expect(validateAuthPassword(''), 'password');
      expect(validateAuthPassword('', requireMinLength: true), 'password');
    });

    test('allows short non-empty passwords on sign-in', () {
      expect(validateAuthPassword('123'), isNull);
    });

    test('enforces minimum length of 8 on sign-up', () {
      expect(
        validateAuthPassword('1234567', requireMinLength: true),
        'password_min_8',
      );
      expect(
        validateAuthPassword('12345678', requireMinLength: true),
        isNull,
      );
    });
  });

  group('validateAuthName', () {
    test('rejects empty names', () {
      expect(validateAuthName(null), 'name');
      expect(validateAuthName(''), 'name');
      expect(validateAuthName('   '), 'name');
    });

    test('enforces 3-character minimum when required', () {
      expect(validateAuthName('Al'), 'name3');
      expect(validateAuthName('Al', requireMinLength: false), isNull);
      expect(validateAuthName('Amina'), isNull);
    });
  });

  group('validateAuthWilaya and validateAuthRole', () {
    test('requires a non-empty wilaya', () {
      expect(validateAuthWilaya(null), 'wilaya_required');
      expect(validateAuthWilaya('   '), 'wilaya_required');
      expect(validateAuthWilaya('Oran'), isNull);
    });

    test('accepts only adopter, owner, or shelter roles', () {
      expect(validateAuthRole('adopter'), isNull);
      expect(validateAuthRole('OWNER'), isNull);
      expect(validateAuthRole(' shelter '), isNull);
      expect(validateAuthRole('admin'), 'role_invalid');
      expect(validateAuthRole(''), 'role_invalid');
      expect(validateAuthRole(null), 'role_invalid');
    });
  });

  group('authValidationMessage', () {
    test('maps every validation code to a non-empty fallback message', () {
      for (final code in const [
        'name',
        'name3',
        'email',
        'email_bad',
        'password',
        'password_min_8',
        'wilaya_required',
        'role_invalid',
      ]) {
        expect(authValidationMessage(code), isNotEmpty);
      }
      expect(
        authValidationMessage('unknown'),
        'Something went wrong, try again',
      );
    });
  });
}
