import '../repositories/ai_analytics_repository.dart';
import '../../data/models/ai_prediction_model.dart';

class GetDailyPredictionsUseCase {
  final AiAnalyticsRepository repository;

  GetDailyPredictionsUseCase(this.repository);

  Future<AiPredictionResponseModel> call(String date) {
    return repository.getDailyPredictions(date);
  }
}
