import 'package:dio/dio.dart';
import '../../domain/repositories/ai_analytics_repository.dart';
import '../models/ai_prediction_model.dart';

class AiAnalyticsRepositoryImpl implements AiAnalyticsRepository {
  final Dio dio;

  AiAnalyticsRepositoryImpl({required this.dio});

  @override
  Future<AiPredictionResponseModel> getDailyPredictions(String date) async {
    try {
      final tzOffset = DateTime.now().timeZoneOffset.inMinutes;
      final response = await dio.get('/api/v1/ai/predictions', queryParameters: {
        'date': date,
        'tz_offset': tzOffset,
      });

      if (response.statusCode == 200) {
        return AiPredictionResponseModel.fromJson(response.data);
      } else {
        throw Exception('Error fetching predictions: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to API: $e');
    }
  }
}
