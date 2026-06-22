import 'package:equatable/equatable.dart';

abstract class AiPredictionsEvent extends Equatable {
  const AiPredictionsEvent();

  @override
  List<Object> get props => [];
}

class FetchDailyPredictions extends AiPredictionsEvent {
  final String date;

  const FetchDailyPredictions(this.date);

  @override
  List<Object> get props => [date];
}
