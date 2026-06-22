import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_daily_predictions_usecase.dart';
import 'ai_predictions_event.dart';
import 'ai_predictions_state.dart';

class AiPredictionsBloc extends Bloc<AiPredictionsEvent, AiPredictionsState> {
  final GetDailyPredictionsUseCase getDailyPredictionsUseCase;

  AiPredictionsBloc({required this.getDailyPredictionsUseCase}) : super(AiPredictionsInitial()) {
    on<FetchDailyPredictions>(_onFetchDailyPredictions);
  }

  Future<void> _onFetchDailyPredictions(FetchDailyPredictions event, Emitter<AiPredictionsState> emit) async {
    emit(AiPredictionsLoading());
    try {
      final data = await getDailyPredictionsUseCase(event.date);
      emit(AiPredictionsLoaded(data));
    } catch (e) {
      emit(AiPredictionsError(e.toString()));
    }
  }
}
