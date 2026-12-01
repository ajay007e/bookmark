/// Choices for how often a reading session checks in, in minutes.
const checkInChoices = [1, 15, 30, 45, 60];

/// Choices for how long there is to answer a check-in, in seconds.
const answerChoices = [10, 15, 30, 60];

class ReadingSettings {
  const ReadingSettings({
    this.checkInMinutes = defaultCheckInMinutes,
    this.answerSeconds = defaultAnswerSeconds,
  });

  static const defaultCheckInMinutes = 30;
  static const defaultAnswerSeconds = 15;

  final int checkInMinutes;
  final int answerSeconds;

  ReadingSettings copyWith({int? checkInMinutes, int? answerSeconds}) =>
      ReadingSettings(
        checkInMinutes: checkInMinutes ?? this.checkInMinutes,
        answerSeconds: answerSeconds ?? this.answerSeconds,
      );
}
