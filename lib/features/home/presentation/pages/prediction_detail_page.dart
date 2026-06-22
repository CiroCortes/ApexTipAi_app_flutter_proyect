import 'package:flutter/material.dart';
import '../../data/models/ai_prediction_model.dart';

class PredictionDetailPage extends StatelessWidget {
  final AiPredictionModel prediction;

  const PredictionDetailPage({super.key, required this.prediction});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Radiografía IA', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF0B132B),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Cabecera del partido
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildTeamLogo(prediction.homeLogo),
                  const SizedBox(width: 16),
                  const Text('VS', style: TextStyle(color: Color(0xFFFFC107), fontWeight: FontWeight.bold, fontSize: 20)),
                  const SizedBox(width: 16),
                  _buildTeamLogo(prediction.awayLogo),
                ],
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  '${prediction.homeTeam} vs ${prediction.awayTeam}',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 30),

              // Pick y Cuota
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1C2541),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFFFC107)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Predicción Óptima', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          const SizedBox(height: 4),
                          Text(
                            prediction.predictionType,
                            style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFC107),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        prediction.odds.toStringAsFixed(2),
                        style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Métricas de Confianza
              const Text(
                'Confianza de Modelos',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 16),
              _buildConfidenceBar('Ganador del Partido', prediction.confidenceWinner),
              _buildConfidenceBar('Goles (Over/Under)', prediction.confidenceOver),
              _buildConfidenceBar('Tiros de Esquina', prediction.confidenceCorners),
              _buildConfidenceBar('Ambos Anotan', prediction.confidenceBtts),
              const SizedBox(height: 30),

              // Justificación IA
              if (prediction.rationale != null && prediction.rationale!.isNotEmpty) ...[
                const Text(
                  'Análisis de la Inteligencia Artificial',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1C2541),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    prediction.rationale!,
                    style: const TextStyle(color: Colors.grey, height: 1.5),
                  ),
                ),
              ],
              
              // Espacio extra al final para asegurar un scroll completo
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTeamLogo(String? url) {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: url != null && url.isNotEmpty
          ? ClipOval(
              child: Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.sports_soccer, color: Colors.grey),
              ),
            )
          : const Icon(Icons.sports_soccer, color: Colors.grey),
    );
  }

  Widget _buildConfidenceBar(String label, int? value) {
    if (value == null) return const SizedBox();
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(color: Colors.white)),
              Text('$value%', style: const TextStyle(color: Color(0xFFFFC107), fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value / 100,
              backgroundColor: Colors.white.withOpacity(0.1),
              color: const Color(0xFFFFC107),
              minHeight: 8,
            ),
          ),
        ],
      ),
    );
  }
}
