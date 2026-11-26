/// Normalizes JSON objects from [dart:convert] / Dio into maps the app can
/// read. Nested Laravel resources often arrive as [Map] with dynamic keys.
Map<String, dynamic> asJsonMap(Object? value) {
  if (value == null) return const {};
  if (value is Map<String, dynamic>) return value;
  if (value is Map) {
    return Map<String, dynamic>.from(value);
  }
  return const {};
}

/// Rows of a Laravel list: a JSON array, or a paginated resource collection
/// `{data: [...]}`.
List<Map<String, dynamic>> jsonMapRows(Object? value) {
  final list = value is Map ? value['data'] : value;
  if (list is! List) return const [];
  return [
    for (final row in list)
      if (row is Map) asJsonMap(row),
  ];
}
