import 'package:flutter/material.dart';

/// Displays an itemized pricing summary card for service bookings.
class PriceBreakdownCard extends StatelessWidget {
  const PriceBreakdownCard({
    super.key,
    this.width,
    this.height,
    required this.currencySymbol,
    required this.basePrice,
    required this.serviceFee,
    this.discount = 0.0,
    this.accentColor = const Color(0xFF111827),
  });

  final double? width;
  final double? height;
  final String currencySymbol;
  final double basePrice;
  final double serviceFee;
  final double discount;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final total = (basePrice + serviceFee - discount).clamp(0.0, double.infinity);

    return Container(
      width: width ?? double.infinity,
      height: height,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRow('Base Service', basePrice),
          const SizedBox(height: 8.0),
          _buildRow('Platform & Coverage Fee', serviceFee),
          if (discount > 0) ...[
            const SizedBox(height: 8.0),
            _buildRow('Discount', -discount, isDiscount: true),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0),
            child: Divider(height: 1.0, color: Color(0xFFE5E7EB)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total',
                style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w700),
              ),
              Text(
                '$currencySymbol ${total.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 18.0,
                  fontWeight: FontWeight.w700,
                  color: accentColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRow(String label, double amount, {bool isDiscount = false}) {
    final formatted = amount < 0
        ? '- $currencySymbol ${amount.abs().toStringAsFixed(2)}'
        : '$currencySymbol ${amount.toStringAsFixed(2)}';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 14.0, color: Color(0xFF6B7280)),
        ),
        Text(
          formatted,
          style: TextStyle(
            fontSize: 14.0,
            fontWeight: FontWeight.w500,
            color: isDiscount ? const Color(0xFF16A34A) : const Color(0xFF111827),
          ),
        ),
      ],
    );
  }
}
