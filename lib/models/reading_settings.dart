/// Choices for how often a reading session checks in, in minutes.
const checkInChoices = [5, 10, 15, 20, 30, 45, 60];

/// Choices for how long there is to answer a check-in, in minutes.
const answerChoices = [1, 2, 3, 5];

class ReadingSettings {
  const ReadingSettings({
    this.checkInMinutes = defaultCheckInMinutes,
    this.answerMinutes = defaultAnswerMinutes,
  });

  static const defaultCheckInMinutes = 15;
  static const defaultAnswerMinutes = 2;

  final int checkInMinutes;
  final int answerMinutes;

  ReadingSettings copyWith({int? checkInMinutes, int? answerMinutes}) =>
      ReadingSettings(
        checkInMinutes: checkInMinutes ?? this.checkInMinutes,
        answerMinutes: answerMinutes ?? this.answerMinutes,
      );
}
