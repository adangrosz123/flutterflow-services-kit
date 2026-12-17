import 'dart:core';

/// Calculates dynamic service fees including distance surcharges,
/// urgent booking multipliers, and payment gateway processing costs.
///
/// Designed for on-demand service marketplaces using FlutterFlow Custom Actions.
Future<Map<String, double>> calculateServiceFee(
  double baseServicePrice,
  double distanceKm,
  double freeRadiusKm,
  double extraKmRate,
  bool isUrgentRequest,
  double urgentMultiplier,
  double gatewayFeePercent,
) async {
  final safeBase = baseServicePrice < 0 ? 0.0 : baseServicePrice;
  final safeDistance = distanceKm < 0 ? 0.0 : distanceKm;
  final safeFreeRadius = freeRadiusKm < 0 ? 0.0 : freeRadiusKm;
  final safeKmRate = extraKmRate < 0 ? 0.0 : extraKmRate;
  final safeUrgentMult = urgentMultiplier < 1.0 ? 1.0 : urgentMultiplier;
  final safeGatewayPercent = gatewayFeePercent.clamp(0.0, 100.0);

  // 1. Calculate extra travel fee outside the free coverage radius
  final billableKm = (safeDistance - safeFreeRadius).clamp(0.0, double.infinity);
  final travelFee = billableKm * safeKmRate;

  // 2. Apply urgency multiplier if requested on short notice
  final urgencySurcharge = isUrgentRequest
      ? (safeBase * (safeUrgentMult - 1.0))
      : 0.0;

  final subtotalBeforeGateway = safeBase + travelFee + urgencySurcharge;

  // 3. Calculate payment gateway processing fee
  final gatewayFee = subtotalBeforeGateway * (safeGatewayPercent / 100.0);
  final finalTotal = subtotalBeforeGateway + gatewayFee;

  return {
    'basePrice': double.parse(safeBase.toStringAsFixed(2)),
    'travelFee': double.parse(travelFee.toStringAsFixed(2)),
    'urgencySurcharge': double.parse(urgencySurcharge.toStringAsFixed(2)),
    'gatewayFee': double.parse(gatewayFee.toStringAsFixed(2)),
    'finalTotal': double.parse(finalTotal.toStringAsFixed(2)),
  };
}
