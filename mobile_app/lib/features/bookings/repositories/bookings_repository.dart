import 'package:dio/dio.dart';
import '../types/booking.dart';
import '../../../core/api/api_client.dart';

class BookingsRepository {
  final ApiClient apiClient;

  BookingsRepository(this.apiClient);

  Future<void> createBooking(
    String bikeId,
    DateTime startTime,
    DateTime endTime,
  ) async {
    try {
      await apiClient.dio.post(
        '/bookings',
        data: {
          'bikeId': bikeId,
          'startTime': startTime.toIso8601String(),
          'endTime': endTime.toIso8601String(),
        },
      );
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Booking>> getBookings() async {
    try {
      final response = await apiClient.dio.get('/bookings');
      return (response.data as List).map((x) => Booking.fromJson(x)).toList();
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Booking>> getOwnerBookings() async {
    try {
      final response = await apiClient.dio.get('/bookings/owner');
      return (response.data as List).map((x) => Booking.fromJson(x)).toList();
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<void> updateBookingStatus(String bookingId, String status) async {
    try {
      await apiClient.dio.post(
        '/bookings/$bookingId/status',
        data: {'status': status},
      );
    } catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dynamic e) {
    if (e is DioException) {
      return 'Failed to process booking';
    }
    return e.toString();
  }
}
