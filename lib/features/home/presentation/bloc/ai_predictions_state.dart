import 'package:equatable/equatable.dart';
import '../../data/models/ai_prediction_model.dart';

abstract class AiPredictionsState extends Equatable {
  const AiPredictionsState();
  
  @override
  List<Object> get props => [];
}

class AiPredictionsInitial extends AiPredictionsState {}

class AiPredictionsLoading extends AiPredictionsState {}

class AiPredictionsLoaded extends AiPredictionsState {
  final AiPredictionResponseModel data;

  const AiPredictionsLoaded(this.data);

  @override
  List<Object> get props => [data];
}

class AiPredictionsError extends AiPredictionsState {
  final String message;

  const AiPredictionsError(this.message);

  @override
  List<Object> get props => [message];
}
