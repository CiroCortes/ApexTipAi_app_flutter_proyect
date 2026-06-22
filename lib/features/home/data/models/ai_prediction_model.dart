class AiPredictionResponseModel {
  final AiPredictionSummary summary;
  final List<AiPredictionModel> predictions;

  AiPredictionResponseModel({required this.summary, required this.predictions});

  factory AiPredictionResponseModel.fromJson(Map<String, dynamic> json) {
    return AiPredictionResponseModel(
      summary: AiPredictionSummary.fromJson(json['summary']),
      predictions: (json['predictions'] as List)
          .map((item) => AiPredictionModel.fromJson(item))
          .toList(),
    );
  }
}

class AiPredictionSummary {
  final int totalTips;
  final int won;
  final int lost;
  final int voided;
  final int pending;
  final double totalUnitsProfit;

  AiPredictionSummary({
    required this.totalTips,
    required this.won,
    required this.lost,
    required this.voided,
    required this.pending,
    required this.totalUnitsProfit,
  });

  factory AiPredictionSummary.fromJson(Map<String, dynamic> json) {
    return AiPredictionSummary(
      totalTips: json['total_tips'] ?? 0,
      won: json['won'] ?? 0,
      lost: json['lost'] ?? 0,
      voided: json['void'] ?? 0,
      pending: json['pending'] ?? 0,
      totalUnitsProfit: (json['total_units_profit'] ?? 0).toDouble(),
    );
  }
}

class AiPredictionModel {
  final dynamic id;
  final String eventDate;
  final String homeTeam;
  final String awayTeam;
  final String sport;
  final String league;
  final String predictionType;
  final double odds;
  final String status;
  final double? pnl;
  final String? rationale;
  final double confidenceScore;
  final bool isPremium;
  final String? homeLogo;
  final String? awayLogo;
  final String? leagueLogo;
  final int? confidenceWinner;
  final int? confidenceOver;
  final int? confidenceCorners;
  final int? confidenceBtts;

  AiPredictionModel({
    required this.id,
    required this.eventDate,
    required this.homeTeam,
    required this.awayTeam,
    required this.sport,
    required this.league,
    required this.predictionType,
    required this.odds,
    required this.status,
    this.pnl,
    this.rationale,
    required this.confidenceScore,
    required this.isPremium,
    this.homeLogo,
    this.awayLogo,
    this.leagueLogo,
    this.confidenceWinner,
    this.confidenceOver,
    this.confidenceCorners,
    this.confidenceBtts,
  });

  factory AiPredictionModel.fromJson(Map<String, dynamic> json) {
    // Extraer equipos de 'event_name' (ej. "Belgium vs Iran") si home_team no existe
    String eventName = json['event_name'] ?? 'Local vs Visitante';
    List<String> teams = eventName.split(' vs ');
    String home = json['home_team'] ?? (teams.isNotEmpty ? teams[0] : 'Local');
    String away = json['away_team'] ?? (teams.length > 1 ? teams[1] : 'Visitante');

    return AiPredictionModel(
      id: json['id'],
      eventDate: json['event_date'] ?? '',
      homeTeam: home,
      awayTeam: away,
      sport: json['sport'] ?? 'football',
      league: json['league_name'] ?? 'Desconocida',
      predictionType: json['selected_market'] ?? 'Match Winner',
      odds: (json['recommended_quota'] ?? 1.0).toDouble(),
      status: json['status'] ?? 'pending',
      pnl: json['pnl'] != null ? (json['pnl'] as num).toDouble() : null,
      rationale: json['ai_justification'],
      confidenceScore: (json['main_pick_confidence'] ?? 0.0).toDouble(),
      isPremium: json['tier'] == 'premium',
      homeLogo: json['home_logo'],
      awayLogo: json['away_logo'],
      leagueLogo: json['league_logo'],
      confidenceWinner: json['confidence_winner'],
      confidenceOver: json['confidence_over'],
      confidenceCorners: json['confidence_corners'],
      confidenceBtts: json['confidence_btts'],
    );
  }
}
