import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String phone;
  final String kycStatus;
  final double trustScore;
  final DateTime createdAt;

  const User({
    required this.id,
    required this.phone,
    required this.kycStatus,
    required this.trustScore,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      phone: json['phone'],
      kycStatus: json['kycStatus'] ?? 'PENDING',
      trustScore: double.tryParse(json['trustScore'].toString()) ?? 0.0,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  @override
  List<Object?> get props => [id, phone, kycStatus, trustScore, createdAt];
}
