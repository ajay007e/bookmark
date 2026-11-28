/// What the user entered when marking a book "did not complete".
class DropResult {
  const DropResult({this.reason, this.page});

  final String? reason;
  final int? page;
}
