import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../features/home/data/repositories/ai_analytics_repository_impl.dart';
import '../../features/home/domain/repositories/ai_analytics_repository.dart';
import '../../features/home/domain/usecases/get_daily_predictions_usecase.dart';
import '../../features/home/presentation/bloc/ai_predictions_bloc.dart';

final sl = GetIt.instance; // sl = Service Locator

Future<void> init() async {
  // ==========================================
  // 1. External Services (BaaS, APIs)
  // ==========================================
  
  // a) Inicialización de Backend Auth (Supabase)
  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL'] ?? '',
    anonKey: dotenv.env['SUPABASE_ANON_KEY'] ?? '',
  );
  sl.registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

  // b) Inicialización de Dio (Cliente HTTP para FastAPI)
  final baseUrl = dotenv.env['FASTAPI_BASE_URL'] ?? 'http://10.0.2.2:8000';
  final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl, 
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  );
  
  // Interceptor para añadir el token de autenticación
  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) async {
      final session = Supabase.instance.client.auth.currentSession;
      if (session != null) {
        options.headers['Authorization'] = 'Bearer ${session.accessToken}';
      }
      return handler.next(options);
    },
  ));

  sl.registerLazySingleton<Dio>(() => dio);

  // c) RevenueCat Configuration (se configurará más a fondo luego)
  // await Purchases.configure(PurchasesConfiguration("TU_PUBLIC_API_KEY"));

  // ==========================================
  // 2. Core (Wrappers, Network Info, etc)
  // ==========================================

  // ==========================================
  // 3. Data Sources (Remotos y Locales)
  // ==========================================

  // ==========================================
  // 4. Repositories (Capa de Datos)
  // ==========================================
  sl.registerLazySingleton<AiAnalyticsRepository>(
    () => AiAnalyticsRepositoryImpl(dio: sl()),
  );

  // ==========================================
  // 5. Use Cases (Capa de Dominio)
  // ==========================================
  sl.registerLazySingleton(() => GetDailyPredictionsUseCase(sl()));

  // ==========================================
  // 6. BLoCs / Cubits (Capa de Presentación)
  // ==========================================
  sl.registerFactory(() => AiPredictionsBloc(getDailyPredictionsUseCase: sl()));
}
