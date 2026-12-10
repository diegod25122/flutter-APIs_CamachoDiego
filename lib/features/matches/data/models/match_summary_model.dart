import '../../domain/entities/match_summary.dart';

/// Mapea un elemento de `matches[]` de GET /v4/matches.
class MatchSummaryModel extends MatchSummary {
  const MatchSummaryModel({
    required super.id,
    required super.competitionId,
    required super.competitionName,
    required super.areaName,
    required super.homeTeam,
    required super.awayTeam,
    required super.homeScore,
    required super.awayScore,
    required super.status,
    required super.utcDate,
  });

  factory MatchSummaryModel.fromJson(Map<String, dynamic> json) {
    final competition = json['competition'] as Map<String, dynamic>;
    final area = json['area'] as Map<String, dynamic>?;
    final homeTeam = json['homeTeam'] as Map<String, dynamic>?;
    final awayTeam = json['awayTeam'] as Map<String, dynamic>?;
    final score = json['score'] as Map<String, dynamic>?;
    final fullTime = score?['fullTime'] as Map<String, dynamic>?;

    return MatchSummaryModel(
      id: json['id'] as int,
      competitionId: competition['id'] as int,
      competitionName: competition['name'] as String,
      areaName: area?['name'] as String?,
      homeTeam: (homeTeam?['name'] as String?) ?? 'Por definir',
      awayTeam: (awayTeam?['name'] as String?) ?? 'Por definir',
      homeScore: fullTime?['home'] as int?,
      awayScore: fullTime?['away'] as int?,
      status: json['status'] as String,
      utcDate: DateTime.parse(json['utcDate'] as String),
    );
  }
}
