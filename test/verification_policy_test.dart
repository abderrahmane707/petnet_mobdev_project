import 'package:flutter_test/flutter_test.dart';
import 'package:petnet_mobdev_project/features/auth/data/verification_policy.dart';

void main() {
  final cutoff = DateTime.utc(2026, 12, 28, 21, 0);

  group('emailVerificationRequired', () {
    test('returns false when account is already verified', () {
      expect(
        emailVerificationRequired(
          emailVerified: true,
          email: 'user@gmail.com',
          createdAt: cutoff.add(const Duration(days: 1)),
          requiredFrom: cutoff,
        ),
        isFalse,
      );
    });

    test('returns false for exempt demo domains', () {
      expect(
        emailVerificationRequired(
          emailVerified: false,
          email: 'shelter1@petnet.dz',
          createdAt: cutoff.add(const Duration(days: 1)),
          requiredFrom: cutoff,
        ),
        isFalse,
      );
      expect(
        emailVerificationRequired(
          emailVerified: false,
          email: 'ADMIN@PETNET.DZ ',
          createdAt: cutoff.add(const Duration(days: 1)),
          requiredFrom: cutoff,
        ),
        isFalse,
      );
    });

    test('returns false when created before the cutoff', () {
      expect(
        emailVerificationRequired(
          emailVerified: false,
          email: 'old@gmail.com',
          createdAt: cutoff.subtract(const Duration(seconds: 1)),
          requiredFrom: cutoff,
        ),
        isFalse,
      );
    });

    test('returns true when created after the cutoff and unverified', () {
      expect(
        emailVerificationRequired(
          emailVerified: false,
          email: 'new@gmail.com',
          createdAt: cutoff.add(const Duration(seconds: 1)),
          requiredFrom: cutoff,
        ),
        isTrue,
      );
    });

    test('returns false when creation time is null', () {
      expect(
        emailVerificationRequired(
          emailVerified: false,
          email: 'user@gmail.com',
          createdAt: null,
          requiredFrom: cutoff,
        ),
        isFalse,
      );
    });

    test('treats exact cutoff timestamp as requiring verification', () {
      expect(
        emailVerificationRequired(
          emailVerified: false,
          email: 'boundary@gmail.com',
          createdAt: cutoff,
          requiredFrom: cutoff,
        ),
        isTrue,
      );
    });
  });
}
