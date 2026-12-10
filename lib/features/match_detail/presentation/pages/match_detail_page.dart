import 'package:flutter/material.dart';

import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/score_formatter.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../domain/entities/match_detail.dart';
import '../../domain/usecases/get_match_detail.dart';

/// Pantalla de detalle (HU-03). Se abre con Navigator.push desde el home;
/// el AppBar trae el ícono de retroceso automáticamente (HU-03 escenario 3).
class MatchDetailPage extends StatefulWidget {
  const MatchDetailPage({
    super.key,
    required this.matchId,
    required this.getMatchDetail,
  });

  final int matchId;
  final GetMatchDetail getMatchDetail;

  @override
  State<MatchDetailPage> createState() => _MatchDetailPageState();
}

class _MatchDetailPageState extends State<MatchDetailPage> {
  late final Future<MatchDetail> _detailFuture;

  @override
  void initState() {
    super.initState();
    // HU-03 escenario 1: consulta la API con el id del partido.
    _detailFuture = widget.getMatchDetail(widget.matchId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del partido')),
      body: FutureBuilder<MatchDetail>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const LoadingView();
          }
          if (snapshot.hasError) {
            return ErrorView.fromObject(snapshot.error);
          }
          return _MatchDetailContent(match: snapshot.data!);
        },
      ),
    );
  }
}

class _MatchDetailContent extends StatelessWidget {
  const _MatchDetailContent({required this.match});

  final MatchDetail match;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final local = match.localDate;
    final score = scoreOrVs(
      status: match.status,
      homeScore: match.homeScore,
      awayScore: match.awayScore,
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Liga y su país
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Icon(Icons.emoji_events_outlined, color: colorScheme.primary, size: 32),
                Text(
                  match.competitionName,
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                if (match.areaName != null)
                  Text(match.areaName!, textAlign: TextAlign.center, style: textTheme.bodyMedium),
              ],
            ),
          ),
        ),
        // Equipos y marcador o 'vs'
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    match.homeTeam,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text(
                    score,
                    style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: Text(
                    match.awayTeam,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Jornada, estadio, fecha y hora local
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              children: [
                // HU-03 escenario 4: sin jornada no se muestra el campo
                // (ni deja un espacio vacío: cada fila trae su propio padding).
                if (match.matchday != null)
                  _InfoRow(
                    icon: Icons.format_list_numbered,
                    text: 'Jornada: ${match.matchday}',
                  ),
                _InfoRow(
                  icon: Icons.place_outlined,
                  text: match.venue != null
                      ? 'Estadio: ${match.venue}'
                      : 'Estadio: No disponible',
                ),
                _InfoRow(
                  icon: Icons.event,
                  text: 'Fecha: ${DateFormatter.longDate(local)}',
                ),
                _InfoRow(
                  icon: Icons.schedule,
                  text: 'Hora: ${DateFormatter.time(local)} (hora local)',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyLarge)),
        ],
      ),
    );
  }
}
