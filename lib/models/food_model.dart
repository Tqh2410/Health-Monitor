class FoodModel {
  FoodModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.calories,
    required this.loggedAt,
    this.photoUrl,
    this.waterMl,
    this.notes,
  });

  final String id;
  final String userId;
  final String name;
  final double calories;
  final DateTime loggedAt;
  final String? photoUrl;
  final int? waterMl;
  final String? notes;

  factory FoodModel.fromJson(Map<String, dynamic> json) {
    return FoodModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      name: json['name'] as String,
      calories: (json['calories'] as num?)?.toDouble() ?? 0,
      loggedAt: DateTime.parse(json['loggedAt'] as String),
      photoUrl: json['photoUrl'] as String?,
      waterMl: json['waterMl'] as int?,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'name': name,
      'calories': calories,
      'loggedAt': loggedAt.toIso8601String(),
      'photoUrl': photoUrl,
      'waterMl': waterMl,
      'notes': notes,
    };
  }
}
