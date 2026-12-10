import '../../domain/entities/match_detail.dart';

/// Mapea la respuesta de GET /v4/matches/{id}.
class MatchDetailModel extends MatchDetail {
  const MatchDetailModel({
    required super.id,
    required super.competitionName,
    required super.areaName,
    required super.homeTeam,
    required super.awayTeam,
    required super.homeScore,
    required super.awayScore,
    required super.status,
    required super.matchday,
    required super.venue,
    required super.utcDate,
  });

  factory MatchDetailModel.fromJson(Map<String, dynamic> json) {
    final competition = json['competition'] as Map<String, dynamic>;
    final area = json['area'] as Map<String, dynamic>?;
    final homeTeam = json['homeTeam'] as Map<String, dynamic>?;
    final awayTeam = json['awayTeam'] as Map<String, dynamic>?;
    final score = json['score'] as Map<String, dynamic>?;
    final fullTime = score?['fullTime'] as Map<String, dynamic>?;
    final rawVenue = (json['venue'] as String?)?.trim();

    return MatchDetailModel(
      id: json['id'] as int,
      competitionName: competition['name'] as String,
      areaName: area?['name'] as String?,
      homeTeam: (homeTeam?['name'] as String?) ?? 'Por definir',
      awayTeam: (awayTeam?['name'] as String?) ?? 'Por definir',
      homeScore: fullTime?['home'] as int?,
      awayScore: fullTime?['away'] as int?,
      status: json['status'] as String,
      matchday: json['matchday'] as int?,
      venue: (rawVenue == null || rawVenue.isEmpty) ? null : rawVenue,
      utcDate: DateTime.parse(json['utcDate'] as String),
    );
  }
}
