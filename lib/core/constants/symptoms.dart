/// Symptoms for daily health tracking
enum Symptom {
  bloating('Bloating', '🎈'),
  fatigue('Fatigue', '😴'),
  headache('Headache', '🤕'),
  nausea('Nausea', '🤢'),
  cravings('Cravings', '🍫'),
  lowEnergy('Low Energy', '🔋'),
  goodEnergy('Good Energy', '⚡'),
  constipation('Constipation', '😣'),
  heartburn('Heartburn', '🔥'),
  moodSwings('Mood Swings', '🎭');

  final String label;
  final String emoji;

  const Symptom(this.label, this.emoji);

  String get displayName => '$emoji $label';
}

/// Activity levels for BMR calculation
enum ActivityLevel {
  sedentary('Sedentary', 'Little or no exercise', 1.2),
  light('Light', 'Exercise 1-3 days/week', 1.375),
  moderate('Moderate', 'Exercise 3-5 days/week', 1.55),
  active('Active', 'Exercise 6-7 days/week', 1.725),
  veryActive('Very Active', 'Hard exercise daily', 1.9);

  final String label;
  final String description;
  final double multiplier;

  const ActivityLevel(this.label, this.description, this.multiplier);
}

/// Gender for BMR calculation
enum Gender {
  male('Male'),
  female('Female');

  final String label;

  const Gender(this.label);
}
