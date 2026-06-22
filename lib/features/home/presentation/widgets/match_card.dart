import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/ai_prediction_model.dart';
import '../pages/prediction_detail_page.dart';

class MatchCard extends StatelessWidget {
  final AiPredictionModel prediction;
  final bool isUserPremium;

  const MatchCard({
    super.key,
    required this.prediction,
    this.isUserPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool canViewPick = true; // Desbloqueado para entorno de desarrollo
    final bool isUnconfirmed = prediction.status == 'unconfirmed';

    return InkWell(
      onTap: () {
        if (!canViewPick) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Contenido VIP. Suscríbete para desbloquear.'),
              backgroundColor: Color(0xFFFFC107),
              duration: Duration(seconds: 2),
            ),
          );
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PredictionDetailPage(prediction: prediction),
            ),
          );
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFF1C2541),
          borderRadius: BorderRadius.circular(16),
          border: prediction.isPremium
              ? Border.all(color: const Color(0xFFFFC107), width: 1.5)
              : Border.all(color: Colors.transparent),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: Liga y Etiqueta
            Row(
              children: [
                if (prediction.leagueLogo != null && prediction.leagueLogo!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Image.network(
                      prediction.leagueLogo!,
                      height: 16,
                      width: 16,
                      errorBuilder: (context, error, stackTrace) => const SizedBox(),
                    ),
                  ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        prediction.league.toUpperCase(),
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      if (prediction.eventDate.isNotEmpty)
                        Text(
                          DateFormat('HH:mm').format(DateTime.parse(prediction.eventDate).toLocal()),
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 10,
                          ),
                        ),
                    ],
                  ),
                ),
                if (isUnconfirmed)
                  Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.orange),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.lock_clock, color: Colors.orange, size: 10),
                        SizedBox(width: 4),
                        Text('ANALIZANDO', style: TextStyle(color: Colors.orange, fontSize: 8, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  )
                else
                  Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.green),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.green, size: 10),
                        SizedBox(width: 4),
                        Text('CONFIRMADO', style: TextStyle(color: Colors.green, fontSize: 8, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                _buildTierBadge(),
              ],
            ),
            const SizedBox(height: 16),

            // Equipos y Score/Tiempo
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _buildMiniLogo(prediction.homeLogo),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              prediction.homeTeam,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _buildMiniLogo(prediction.awayLogo),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              prediction.awayTeam,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0B132B),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'APEX',
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFFFFC107),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${prediction.confidenceScore.toInt()}%',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Contenido Ofuscado o Pick
            _buildPickSection(canViewPick, isUnconfirmed),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniLogo(String? url) {
    if (url == null || url.isEmpty) {
      return const Icon(Icons.shield, color: Colors.grey, size: 20);
    }
    return Image.network(
      url,
      height: 20,
      width: 20,
      errorBuilder: (context, error, stackTrace) => const Icon(Icons.shield, color: Colors.grey, size: 20),
    );
  }

  Widget _buildTierBadge() {
    if (!prediction.isPremium) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF00E676).withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF00E676)),
        ),
        child: const Text(
          'GRATIS',
          style: TextStyle(
            color: Color(0xFF00E676),
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      );
    } else {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFFFC107).withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          children: [
            Icon(Icons.star, color: Color(0xFFFFC107), size: 12),
            SizedBox(width: 4),
            Text(
              'VIP',
              style: TextStyle(
                color: Color(0xFFFFC107),
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    }
  }

  Widget _buildPickSection(bool canViewPick, bool isUnconfirmed) {

    if (!canViewPick) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: const Color(0xFF0B132B),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFFFC107).withOpacity(0.5)),
        ),
        child: const Row(
          children: [
            Icon(Icons.lock, color: Color(0xFFFFC107), size: 20),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'CONTENIDO PREMIUM. Suscríbete para ver la selección de IA.',
                style: TextStyle(color: Color(0xFFFFC107), fontSize: 12),
              ),
            ),
            Icon(Icons.chevron_right, color: Color(0xFFFFC107)),
          ],
        ),
      );
    }

    // Usuario puede ver el pick
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: prediction.status == 'won'
            ? const Color(0xFF00E676).withOpacity(0.1)
            : prediction.status == 'lost' 
              ? Colors.red.withOpacity(0.1)
              : const Color(0xFF0B132B),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: prediction.status == 'won'
              ? const Color(0xFF00E676)
              : prediction.status == 'lost'
                ? Colors.red
                : Colors.transparent,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              prediction.predictionType,
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          if (prediction.status == 'won')
            const Icon(Icons.check_circle, color: Color(0xFF00E676))
          else if (prediction.status == 'lost')
            const Icon(Icons.cancel, color: Colors.red)
          else
            Text(
              prediction.odds.toStringAsFixed(2),
              style: const TextStyle(color: Color(0xFFFFC107), fontWeight: FontWeight.bold),
            ),
        ],
      ),
    );
  }
}
