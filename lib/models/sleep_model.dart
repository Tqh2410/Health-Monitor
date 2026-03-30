class SleepModel {
  SleepModel({
    required this.id,
    required this.userId,
    required this.sleepStart,
    required this.sleepEnd,
    required this.qualityScore,
    this.notes,
  });

  final String id;
  final String userId;
  final DateTime sleepStart;
  final DateTime sleepEnd;
  final int qualityScore; // 1-10
  final String? notes;

  factory SleepModel.fromJson(Map<String, dynamic> json) {
    return SleepModel(
      id: json['id'] as String,
      userId: json['userId'] as String,
      sleepStart: DateTime.parse(json['sleepStart'] as String),
      sleepEnd: DateTime.parse(json['sleepEnd'] as String),
      qualityScore: json['qualityScore'] as int? ?? 0,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'sleepStart': sleepStart.toIso8601String(),
      'sleepEnd': sleepEnd.toIso8601String(),
      'qualityScore': qualityScore,
      'notes': notes,
    };
  }
}
