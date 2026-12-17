import 'package:flutter/material.dart';

/// A reusable status pill badge for service marketplace bookings.
///
/// Automatically maps standard booking status keys (`pending`, `confirmed`,
/// `in_progress`, `completed`, `cancelled`) to semantic colors and labels.
class BookingStatusBadge extends StatelessWidget {
  const BookingStatusBadge({
    super.key,
    this.width,
    this.height,
    required this.status,
    this.customLabel,
    this.borderRadius = 20.0,
  });

  final double? width;
  final double? height;
  final String status;
  final String? customLabel;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final normalized = status.trim().toLowerCase();
    final _StatusStyle style = _resolveStyle(normalized);

    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 6.0),
      decoration: BoxDecoration(
        color: style.backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: style.borderColor, width: 1.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(style.icon, size: 14.0, color: style.textColor),
          const SizedBox(width: 6.0),
          Text(
            customLabel ?? style.defaultLabel,
            style: TextStyle(
              color: style.textColor,
              fontSize: 12.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  _StatusStyle _resolveStyle(String key) {
    switch (key) {
      case 'confirmed':
        return _StatusStyle(
          defaultLabel: 'Confirmed',
          backgroundColor: const Color(0xFFE8F5E9),
          borderColor: const Color(0xFFA5D6A7),
          textColor: const Color(0xFF2E7D32),
          icon: Icons.check_circle_outline,
        );
      case 'in_progress':
        return _StatusStyle(
          defaultLabel: 'In Progress',
          backgroundColor: const Color(0xFFE3F2FD),
          borderColor: const Color(0xFF90CAF9),
          textColor: const Color(0xFF1565C0),
          icon: Icons.autorenew,
        );
      case 'completed':
        return _StatusStyle(
          defaultLabel: 'Completed',
          backgroundColor: const Color(0xFFF3E5F5),
          borderColor: const Color(0xFFCE93D8),
          textColor: const Color(0xFF6A1B9A),
          icon: Icons.verified_outlined,
        );
      case 'cancelled':
        return _StatusStyle(
          defaultLabel: 'Cancelled',
          backgroundColor: const Color(0xFFFFEBEE),
          borderColor: const Color(0xFFEF9A9A),
          textColor: const Color(0xFFC62828),
          icon: Icons.cancel_outlined,
        );
      case 'pending':
      default:
        return _StatusStyle(
          defaultLabel: 'Pending',
          backgroundColor: const Color(0xFFFFF8E1),
          borderColor: const Color(0xFFFFE082),
          textColor: const Color(0xFFF57F17),
          icon: Icons.schedule,
        );
    }
  }
}

class _StatusStyle {
  const _StatusStyle({
    required this.defaultLabel,
    required this.backgroundColor,
    required this.borderColor,
    required this.textColor,
    required this.icon,
  });

  final String defaultLabel;
  final Color backgroundColor;
  final Color borderColor;
  final Color textColor;
  final IconData icon;
}
