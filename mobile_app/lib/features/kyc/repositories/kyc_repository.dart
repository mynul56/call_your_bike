import 'dart:io';
import 'package:dio/dio.dart';
import '../../../core/api/api_client.dart';

class KycRepository {
  final ApiClient apiClient;

  KycRepository(this.apiClient);

  Future<void> uploadKyc(File idImage, File selfieImage) async {
    try {
      String idFileName = idImage.path.split('/').last;
      String selfieFileName = selfieImage.path.split('/').last;

      FormData formData = FormData.fromMap({
        'idImage': await MultipartFile.fromFile(
          idImage.path,
          filename: idFileName,
        ),
        'selfieImage': await MultipartFile.fromFile(
          selfieImage.path,
          filename: selfieFileName,
        ),
      });

      await apiClient.dio.post('/users/kyc', data: formData);
    } catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dynamic e) {
    if (e is DioException) {
      if (e.response != null) {
        return e.response?.data['message'] ?? 'An error occurred';
      }
      return 'Connection error';
    }
    return e.toString();
  }
}
