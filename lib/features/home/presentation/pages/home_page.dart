import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/di/injection_container.dart';
import '../bloc/ai_predictions_bloc.dart';
import '../bloc/ai_predictions_event.dart';
import '../bloc/ai_predictions_state.dart';
import '../widgets/match_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late DateTime _selectedDate;
  late AiPredictionsBloc _predictionsBloc;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _predictionsBloc = sl<AiPredictionsBloc>();
    _fetchPredictionsForDate(_selectedDate);
  }

  void _fetchPredictionsForDate(DateTime date) {
    // Formato requerido por el backend: YYYY-MM-DD
    final formattedDate = DateFormat('yyyy-MM-dd').format(date);
    _predictionsBloc.add(FetchDailyPredictions(formattedDate));
  }

  @override
  void dispose() {
    _predictionsBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => _predictionsBloc,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.auto_awesome, color: Color(0xFFFFC107)),
              const SizedBox(width: 8),
              const Text(
                'ApexTip AI',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: const BoxDecoration(
                  color: Color(0xFFFFC107),
                  borderRadius: BorderRadius.all(Radius.circular(4)),
                ),
                child: const Text(
                  'PRO',
                  style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () {},
            ),
          ],
        ),
        body: CustomScrollView(
          slivers: [
            // Calendario Horizontal
            SliverToBoxAdapter(
              child: _buildHorizontalCalendar(),
            ),

            // Título de Sección
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Icon(Icons.emoji_events, color: Color(0xFFFFC107), size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Selecciones IA del Día',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // BlocBuilder para Lista de Partidos Reales
            SliverToBoxAdapter(
              child: BlocBuilder<AiPredictionsBloc, AiPredictionsState>(
                builder: (context, state) {
                  if (state is AiPredictionsLoading) {
                    return const Padding(
                      padding: EdgeInsets.all(40.0),
                      child: Center(child: CircularProgressIndicator(color: Color(0xFFFFC107))),
                    );
                  } else if (state is AiPredictionsError) {
                    return Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Center(
                        child: Text(
                          'Error cargando selecciones: ${state.message}',
                          style: const TextStyle(color: Colors.red),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  } else if (state is AiPredictionsLoaded) {
                    if (state.data.predictions.isEmpty) {
                      return const Padding(
                        padding: EdgeInsets.all(40.0),
                        child: Center(
                          child: Text(
                            'No hay predicciones IA para esta fecha.',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      );
                    }

                    return Column(
                      children: state.data.predictions.map((prediction) {
                        return MatchCard(
                          prediction: prediction,
                          isUserPremium: false, // Cambiar a true si el usuario logueado es Premium
                        );
                      }).toList(),
                    );
                  }
                  return const SizedBox(); // Estado Inicial
                },
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontalCalendar() {
    // Generar últimos 2 días y próximos 5 días
    final today = DateTime.now();
    final List<DateTime> dateList = List.generate(7, (index) => today.subtract(Duration(days: 2)).add(Duration(days: index)));

    return Container(
      height: 80,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: dateList.length,
        itemBuilder: (context, index) {
          final date = dateList[index];
          final isSelected = date.year == _selectedDate.year &&
                             date.month == _selectedDate.month &&
                             date.day == _selectedDate.day;
          
          final isToday = date.year == today.year &&
                          date.month == today.month &&
                          date.day == today.day;

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedDate = date;
              });
              _fetchPredictionsForDate(date);
            },
            child: Container(
              width: 60,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFFFC107) : const Color(0xFF1C2541),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? const Color(0xFFFFC107) : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    isToday ? 'HOY' : DateFormat('E', 'es').format(date).toUpperCase(),
                    style: TextStyle(
                      color: isSelected ? Colors.black : Colors.grey,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${date.day}',
                    style: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    DateFormat('MMM', 'es').format(date).toUpperCase(),
                    style: TextStyle(
                      color: isSelected ? Colors.black87 : Colors.grey,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
