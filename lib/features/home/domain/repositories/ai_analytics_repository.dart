import '../../data/models/ai_prediction_model.dart';

abstract class AiAnalyticsRepository {
  Future<AiPredictionResponseModel> getDailyPredictions(String date);
}
