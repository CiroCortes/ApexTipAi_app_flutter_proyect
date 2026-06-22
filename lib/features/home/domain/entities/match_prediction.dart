enum PredictionStatus { unconfirmed, pending, won, lost }

class MatchPrediction {
  final String id;
  final String leagueName;
  final String homeTeam;
  final String awayTeam;
  final DateTime matchTime;
  final String homeFlagUrl;
  final String awayFlagUrl;
  final int apexVelocity;
  final bool isFree;
  final PredictionStatus status;
  final String? pickTitle;
  final String? pickOdds;
  final bool isTopMatch;

  const MatchPrediction({
    required this.id,
    required this.leagueName,
    required this.homeTeam,
    required this.awayTeam,
    required this.matchTime,
    required this.homeFlagUrl,
    required this.awayFlagUrl,
    required this.apexVelocity,
    required this.isFree,
    required this.status,
    this.pickTitle,
    this.pickOdds,
    this.isTopMatch = false,
  });
}
