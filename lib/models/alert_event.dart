class AlertEvent {
  AlertEvent({
    required this.id,
    required this.userId,
    required this.type,
    required this.triggeredAt,
    required this.message,
  });

  final String id;
  final String userId;
  final String type; // idle, high_heart_rate, light
  final DateTime triggeredAt;
  final String message;

  factory AlertEvent.fromJson(Map<String, dynamic> json) {
    return AlertEvent(
      id: json['id'] as String,
      userId: json['userId'] as String,
      type: json['type'] as String,
      triggeredAt: DateTime.parse(json['triggeredAt'] as String),
      message: json['message'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'type': type,
      'triggeredAt': triggeredAt.toIso8601String(),
      'message': message,
    };
  }
}
