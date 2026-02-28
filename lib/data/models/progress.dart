class LevelProgress {
  final int? id;
  final int userId;
  final int levelId;
  final int subStage;
  final int stars;
  final int bestScore;
  final int attempts;
  final bool completed;
  final double accuracy;
  final String lastAttemptDate;

  LevelProgress({
    this.id,
    required this.userId,
    required this.levelId,
    this.subStage = 0,
    this.stars = 0,
    this.bestScore = 0,
    this.attempts = 0,
    this.completed = false,
    this.accuracy = 0.0,
    this.lastAttemptDate = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': userId,
      'level_id': levelId,
      'sub_stage': subStage,
      'stars': stars,
      'best_score': bestScore,
      'attempts': attempts,
      'completed': completed ? 1 : 0,
      'accuracy': accuracy,
      'last_attempt_date': lastAttemptDate,
    };
  }

  factory LevelProgress.fromMap(Map<String, dynamic> map) {
    return LevelProgress(
      id: map['id'],
      userId: map['user_id'],
      levelId: map['level_id'],
      subStage: map['sub_stage'] ?? 0,
      stars: map['stars'] ?? 0,
      bestScore: map['best_score'] ?? 0,
      attempts: map['attempts'] ?? 0,
      completed: map['completed'] == 1,
      accuracy: (map['accuracy'] ?? 0).toDouble(),
      lastAttemptDate: map['last_attempt_date'] ?? '',
    );
  }

  LevelProgress copyWith({
    int? id,
    int? userId,
    int? levelId,
    int? subStage,
    int? stars,
    int? bestScore,
    int? attempts,
    bool? completed,
    double? accuracy,
    String? lastAttemptDate,
  }) {
    return LevelProgress(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      levelId: levelId ?? this.levelId,
      subStage: subStage ?? this.subStage,
      stars: stars ?? this.stars,
      bestScore: bestScore ?? this.bestScore,
      attempts: attempts ?? this.attempts,
      completed: completed ?? this.completed,
      accuracy: accuracy ?? this.accuracy,
      lastAttemptDate: lastAttemptDate ?? this.lastAttemptDate,
    );
  }
}
