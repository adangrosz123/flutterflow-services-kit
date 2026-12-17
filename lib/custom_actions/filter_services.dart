// Automatic FlutterFlow imports
// Imports required for standalone Dart/Flutter usage
import 'dart:core';

/// Filters a list of service maps based on optional category, subcategory,
/// city, and search keyword criteria.
///
/// Designed for FlutterFlow Custom Actions where Firestore compound queries
/// reach indexing limits.
Future<List<Map<String, dynamic>>> filterServices(
  List<Map<String, dynamic>> services,
  String? category,
  String? subcategory,
  String? city,
  String? searchQuery,
) async {
  return services.where((service) {
    final serviceCategory = (service['category'] ?? '').toString().toLowerCase();
    final serviceSubcategory = (service['subcategory'] ?? '').toString().toLowerCase();
    final serviceCity = (service['city'] ?? '').toString().toLowerCase();
    final serviceTitle = (service['title'] ?? '').toString().toLowerCase();
    final serviceDescription = (service['description'] ?? '').toString().toLowerCase();

    // 1. Match category if provided
    if (category != null && category.trim().isNotEmpty) {
      if (serviceCategory != category.trim().toLowerCase()) {
        return false;
      }
    }

    // 2. Match subcategory if provided
    if (subcategory != null && subcategory.trim().isNotEmpty) {
      if (serviceSubcategory != subcategory.trim().toLowerCase()) {
        return false;
      }
    }

    // 3. Match city if provided
    if (city != null && city.trim().isNotEmpty) {
      if (serviceCity != city.trim().toLowerCase()) {
        return false;
      }
    }

    // 4. Match search query against title or description
    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final query = searchQuery.trim().toLowerCase();
      final matchesTitle = serviceTitle.contains(query);
      final matchesDesc = serviceDescription.contains(query);
      if (!matchesTitle && !matchesDesc) {
        return false;
      }
    }

    return true;
  }).toList();
}

