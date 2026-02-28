class AppUser {
  final int? id;
  final String username;
  final String displayName;
  final int totalXp;
  final int currentLevel;
  final int currentStreak;
  final int longestStreak;
  final String lastPlayedDate;
  final String createdAt;

  AppUser({
    this.id,
    required this.username,
    required this.displayName,
    this.totalXp = 0,
    this.currentLevel = 1,
    this.currentStreak = 0,
    this.longestStreak = 0,
    this.lastPlayedDate = '',
    this.createdAt = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'username': username,
      'display_name': displayName,
      'total_xp': totalXp,
      'current_level': currentLevel,
      'current_streak': currentStreak,
      'longest_streak': longestStreak,
      'last_played_date': lastPlayedDate,
      'created_at': createdAt,
    };
  }

  factory AppUser.fromMap(Map<String, dynamic> map) {
    return AppUser(
      id: map['id'],
      username: map['username'],
      displayName: map['display_name'] ?? '',
      totalXp: map['total_xp'] ?? 0,
      currentLevel: map['current_level'] ?? 1,
      currentStreak: map['current_streak'] ?? 0,
      longestStreak: map['longest_streak'] ?? 0,
      lastPlayedDate: map['last_played_date'] ?? '',
      createdAt: map['created_at'] ?? '',
    );
  }

  AppUser copyWith({
    int? id,
    String? username,
    String? displayName,
    int? totalXp,
    int? currentLevel,
    int? currentStreak,
    int? longestStreak,
    String? lastPlayedDate,
    String? createdAt,
  }) {
    return AppUser(
      id: id ?? this.id,
      username: username ?? this.username,
      displayName: displayName ?? this.displayName,
      totalXp: totalXp ?? this.totalXp,
      currentLevel: currentLevel ?? this.currentLevel,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastPlayedDate: lastPlayedDate ?? this.lastPlayedDate,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
