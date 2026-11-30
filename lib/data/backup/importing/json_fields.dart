/// Reads a field that must be there.
T requireField<T>(Map<String, dynamic> j, String k) {
  final v = j[k];
  if (v is T) return v;
  throw FormatException('Missing or invalid "$k" in the backup.');
}

/// Reads a field that may be missing.
T? optionalField<T>(Map<String, dynamic> j, String k) {
  final v = j[k];
  if (v == null) return null;
  if (v is T) return v;
  throw FormatException('Invalid "$k" in the backup.');
}

/// Finds the enum value saved by its name.
T enumByName<T extends Enum>(List<T> values, String name) => values.firstWhere(
  (v) => v.name == name,
  orElse: () => throw FormatException('Unknown value "$name" in the backup.'),
);

/// An enum field that may be missing.
T? optionalEnumField<T extends Enum>(
  List<T> values,
  Map<String, dynamic> j,
  String k,
) {
  final s = optionalField<String>(j, k);
  return s == null ? null : enumByName(values, s);
}

/// A date field that may be missing.
DateTime? optionalDateField(Map<String, dynamic> j, String k) {
  final s = optionalField<String>(j, k);
  return s == null ? null : DateTime.parse(s);
}
