import 'package:equatable/equatable.dart';
import '../../bikes/types/bike.dart';
import '../../auth/types/user_model.dart';

enum BookingStatus {
  pending,
  confirmed,
  active,
  completed,
  cancelled,
  approved,
  rejected,
}

class Booking extends Equatable {
  final String id;
  final Bike bike;
  final User user;
  final DateTime startTime;
  final DateTime endTime;
  final double totalAmount;
  final BookingStatus status;
  final DateTime createdAt;

  const Booking({
    required this.id,
    required this.bike,
    required this.user,
    required this.startTime,
    required this.endTime,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      bike: Bike.fromJson(json['bike']),
      user: User.fromJson(json['user']),
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      totalAmount: double.parse(json['totalAmount'].toString()),
      status: _parseStatus(json['status']),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  static BookingStatus _parseStatus(String status) {
    switch (status.toUpperCase()) {
      case 'CONFIRMED':
        return BookingStatus.confirmed;
      case 'ACTIVE':
        return BookingStatus.active;
      case 'COMPLETED':
        return BookingStatus.completed;
      case 'CANCELLED':
        return BookingStatus.cancelled;
      case 'APPROVED':
        return BookingStatus.approved;
      case 'REJECTED':
        return BookingStatus.rejected;
      default:
        return BookingStatus.pending;
    }
  }

  @override
  List<Object?> get props => [id, bike, user, startTime, endTime, status];
}
