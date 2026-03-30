class HabitModel {
  HabitModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.targetPerDay,
    required this.currentStreak,
    required this.updatedAt,
  });

  final String id;
  final String userId;
  final String title;
  final int targetPerDay;
  final int currentStreak;
  final DateTime updatedAt;

  factory HabitModel.fromJson(Map<String, dynamic> json) {
    return HabitModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      title: json['title'] as String,
      targetPerDay: json['targetPerDay'] as int? ?? 1,
      currentStreak: json['currentStreak'] as int? ?? 0,
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'targetPerDay': targetPerDay,
      'currentStreak': currentStreak,
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
