/// The text of one small card on the Stats page.
class StatTileData {
  const StatTileData(this.label, this.value, {this.note});

  final String label;
  final String value;
  final String? note;
}
