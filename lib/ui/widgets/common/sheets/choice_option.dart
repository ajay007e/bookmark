/// One row of a choice sheet.
class ChoiceOption<T> {
  const ChoiceOption(this.value, this.title, [this.subtitle]);

  final T value;
  final String title;
  final String? subtitle;
}
