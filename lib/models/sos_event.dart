class SosEvent {
  SosEvent({
    required this.id,
    required this.userId,
    required this.latitude,
    required this.longitude,
    required this.sentAt,
    this.message,
  });

  final String id;
  final String userId;
  final double latitude;
  final double longitude;
  final DateTime sentAt;
  final String? message;

  factory SosEvent.fromJson(Map<String, dynamic> json) {
    return SosEvent(
      id: json['id'] as String,
      userId: json['userId'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      sentAt: DateTime.parse(json['sentAt'] as String),
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'latitude': latitude,
      'longitude': longitude,
      'sentAt': sentAt.toIso8601String(),
      'message': message,
    };
  }
}
