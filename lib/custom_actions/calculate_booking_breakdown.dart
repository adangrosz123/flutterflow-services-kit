import 'dart:core';

/// Calculates the financial breakdown for an on-demand service booking.
///
/// Returns a structured map containing:
/// - `subtotal`: Base service price multiplied by quantity/hours.
/// - `platformFee`: Fee retained by the marketplace.
/// - `totalClientAmount`: Final amount charged to the customer.
/// - `providerPayout`: Net amount transferred to the independent provider.
Future<Map<String, double>> calculateBookingBreakdown(
  double baseHourlyRate,
  double durationHours,
  double platformFeePercentage,
  double discountAmount,
) async {
  // Ensure non-negative inputs
  final safeRate = baseHourlyRate < 0 ? 0.0 : baseHourlyRate;
  final safeHours = durationHours < 0 ? 0.0 : durationHours;
  final safeFeePercent = platformFeePercentage.clamp(0.0, 100.0);
  final safeDiscount = discountAmount < 0 ? 0.0 : discountAmount;

  final rawSubtotal = safeRate * safeHours;
  final discountedSubtotal = (rawSubtotal - safeDiscount).clamp(0.0, double.infinity);

  final platformFee = double.parse(
    (discountedSubtotal * (safeFeePercent / 100)).toStringAsFixed(2),
  );

  final providerPayout = double.parse(
    (discountedSubtotal - platformFee).toStringAsFixed(2),
  );

  final totalClientAmount = double.parse(
    discountedSubtotal.toStringAsFixed(2),
  );

  return {
    'subtotal': double.parse(rawSubtotal.toStringAsFixed(2)),
    'platformFee': platformFee,
    'providerPayout': providerPayout,
    'totalClientAmount': totalClientAmount,
  };
}
