class Badge {
  final String id;
  final String name;
  final String description;
  final String icon;
  final bool earned;
  final String earnedDate;

  Badge({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    this.earned = false,
    this.earnedDate = '',
  });

  Map<String, dynamic> toMap() {
    return {
      'badge_id': id,
      'name': name,
      'description': description,
      'icon': icon,
      'earned': earned ? 1 : 0,
      'earned_date': earnedDate,
    };
  }

  factory Badge.fromMap(Map<String, dynamic> map) {
    return Badge(
      id: map['badge_id'],
      name: map['name'],
      description: map['description'],
      icon: map['icon'],
      earned: map['earned'] == 1,
      earnedDate: map['earned_date'] ?? '',
    );
  }

  Badge copyWith({bool? earned, String? earnedDate}) {
    return Badge(
      id: id,
      name: name,
      description: description,
      icon: icon,
      earned: earned ?? this.earned,
      earnedDate: earnedDate ?? this.earnedDate,
    );
  }
}
