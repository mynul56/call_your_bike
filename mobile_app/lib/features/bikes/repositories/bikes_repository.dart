import 'package:dio/dio.dart';
import '../../bikes/types/bike.dart';
import '../../../core/api/api_client.dart';

class BikesRepository {
  final ApiClient apiClient;

  BikesRepository(this.apiClient);

  Future<void> createBike(
    String model,
    String brand,
    double pricePerHour,
    double pricePerDay,
    String location,
    String description,
    String imagePath,
  ) async {
    try {
      final fileName = imagePath.split('/').last;

      final formData = FormData.fromMap({
        'model': model,
        'brand': brand,
        'pricePerHour': pricePerHour,
        'pricePerDay': pricePerDay,
        'location': location,
        'description': description,
        'image': await MultipartFile.fromFile(imagePath, filename: fileName),
      });

      await apiClient.dio.post('/bikes', data: formData);
    } catch (e) {
      throw _handleError(e);
    }
  }

  Future<List<Bike>> getBikes({
    String? search,
    String? brand,
    double? minPrice,
    double? maxPrice,
  }) async {
    try {
      final response = await apiClient.dio.get(
        '/bikes',
        queryParameters: {
          if (search != null && search.isNotEmpty) 'search': search,
          if (brand != null && brand.isNotEmpty) 'brand': brand,
          if (minPrice != null) 'minPrice': minPrice,
          if (maxPrice != null) 'maxPrice': maxPrice,
        },
      );
      return (response.data as List).map((x) => Bike.fromJson(x)).toList();
    } catch (e) {
      throw _handleError(e);
    }
  }

  String _handleError(dynamic e) {
    if (e is DioException) {
      return 'Failed to load bikes';
    }
    return e.toString();
  }
}
