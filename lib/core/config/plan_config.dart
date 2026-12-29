/// Single source of truth for plan limits, price, and photo caps (Decision D7).
class PlanConfig {
  PlanConfig._();

  static const int freeShelterLimit = 2;
  static const int ownerLimit = 5;
  static const int priceDa = 1200;
  static const int maxPhotos = 3;
  static const int maxReceiptBytes = 200 * 1024;

  static String get formattedPriceDa => '${_formatThousands(priceDa)} DA';

  static String _formatThousands(int value) {
    final s = value.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return buf.toString();
  }
}
