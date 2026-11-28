import '../enums.dart';

/// What the user entered in the progress sheet.
class ProgressResult {
  const ProgressResult({
    required this.unit,
    required this.pageCount,
    required this.value,
    this.minutes,
  });

  final ProgressUnit unit;
  final int? pageCount;
  final int value;
  final int? minutes;
}
