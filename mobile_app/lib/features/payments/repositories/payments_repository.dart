import 'package:dio/dio.dart';
import '../../../core/api/api_client.dart';

class PaymentsRepository {
  final ApiClient apiClient;

  PaymentsRepository(this.apiClient);

  Future<String> createPaymentIntent(String bookingId) async {
    try {
      final response = await apiClient.dio.post(
        '/payments/create-intent',
        data: {'bookingId': bookingId},
      );
      return response.data['clientSecret'];
    } catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dynamic e) {
    if (e is DioException) {
      return 'Failed to initiate payment';
    }
    return e.toString();
  }
}
