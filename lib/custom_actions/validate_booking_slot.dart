import 'dart:core';

/// Validates whether a requested booking time slot overlaps with existing
/// confirmed bookings or falls in the past.
///
/// Returns `true` if the slot is valid and available, `false` otherwise.
Future<bool> validateBookingSlot(
  DateTime requestedStart,
  int durationMinutes,
  List<DateTime> existingBookingStarts,
  List<int> existingBookingDurations,
  int minimumLeadTimeMinutes,
) async {
  final now = DateTime.now();
  final earliestAllowedStart = now.add(Duration(minutes: minimumLeadTimeMinutes));

  // 1. Reject bookings in the past or too close to current time
  if (requestedStart.isBefore(earliestAllowedStart)) {
    return false;
  }

  if (durationMinutes <= 0) {
    return false;
  }

  final requestedEnd = requestedStart.add(Duration(minutes: durationMinutes));

  // 2. Check against existing bookings for time overlaps
  final count = existingBookingStarts.length < existingBookingDurations.length
      ? existingBookingStarts.length
      : existingBookingDurations.length;

  for (int i = 0; i < count; i++) {
    final existingStart = existingBookingStarts[i];
    final existingEnd = existingStart.add(
      Duration(minutes: existingBookingDurations[i]),
    );

    final overlaps = requestedStart.isBefore(existingEnd) &&
        requestedEnd.isAfter(existingStart);

    if (overlaps) {
      return false;
    }
  }

  return true;
}
