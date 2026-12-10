import 'package:flutter/material.dart';

import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../core/widgets/message_view.dart';
import '../../domain/entities/league_matches.dart';
import '../../domain/usecases/get_matches_by_date.dart';
import '../widgets/league_header.dart';
import '../widgets/match_card.dart';

/// Home screen.
/// HU-01: al abrir muestra los partidos del día actual del dispositivo.
/// HU-02: permite elegir otra fecha con DatePicker (±30 días).
class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.getMatchesByDate,
    required this.detailPageBuilder,
  });

  final GetMatchesByDate getMatchesByDate;

  /// La pantalla de detalle la construye la composición de la app,
  /// así este slice no depende del slice de detalle.
  final Widget Function(int matchId) detailPageBuilder;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const String _emptyMessage = 'No hay partidos programados en esta fecha';
  static const int _rangeDays = 30;

  late DateTime _selectedDate;

  // El Future se guarda en el estado (no se crea en build) para que el
  // FutureBuilder no vuelva a llamar a la API en cada redibujado ni al
  // regresar del detalle (HU-03 escenario 3).
  late Future<List<LeagueMatches>> _matchesFuture;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateFormatter.dateOnly(DateTime.now());
    _matchesFuture = widget.getMatchesByDate(_selectedDate);
  }

  Future<void> _pickDate() async {
    final today = DateFormatter.dateOnly(DateTime.now());
    // HU-02 escenario 3: hoy - 30 hasta hoy + 30, ambos incluidos.
    final firstDate = DateTime(today.year, today.month, today.day - _rangeDays);
    final lastDate = DateTime(today.year, today.month, today.day + _rangeDays);

    // Se abre posicionado en la fecha que se está mostrando
    // (se acota por si la app quedó abierta desde otro día).
    var initialDate = _selectedDate;
    if (initialDate.isBefore(firstDate)) initialDate = firstDate;
    if (initialDate.isAfter(lastDate)) initialDate = lastDate;

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: 'Selecciona una fecha',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
    );

    // HU-02 escenario 4: si se cierra sin confirmar no cambia nada.
    if (picked == null || !mounted) return;

    setState(() {
      _selectedDate = DateFormatter.dateOnly(picked);
      _matchesFuture = widget.getMatchesByDate(_selectedDate);
    });
  }

  void _openDetail(int matchId) {
    // HU-03 escenario 1: navegación con Navigator.push.
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => widget.detailPageBuilder(matchId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // HU-02 escenarios 1 y 2: la fecha consultada siempre visible.
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Partidos'),
            Text(
              DateFormatter.longDate(_selectedDate),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            tooltip: 'Elegir fecha',
            onPressed: _pickDate,
          ),
        ],
      ),
      body: FutureBuilder<List<LeagueMatches>>(
        future: _matchesFuture,
        builder: (context, snapshot) {
          // HU-01 escenario 4
          if (snapshot.connectionState != ConnectionState.done) {
            return const LoadingView();
          }
          // HU-01 escenario 3
          if (snapshot.hasError) {
            return ErrorView.fromObject(snapshot.error);
          }
          final leagues = snapshot.data ?? const <LeagueMatches>[];
          // HU-01 escenario 2 / HU-02 escenario 2
          if (leagues.isEmpty) {
            return const MessageView(_emptyMessage);
          }
          // HU-01 escenario 1 / HU-02 escenario 1
          return _MatchesList(leagues: leagues, onMatchTap: _openDetail);
        },
      ),
    );
  }
}

class _MatchesList extends StatelessWidget {
  const _MatchesList({required this.leagues, required this.onMatchTap});

  final List<LeagueMatches> leagues;
  final void Function(int matchId) onMatchTap;

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[];
    for (final league in leagues) {
      items.add(LeagueHeader(league: league));
      for (final match in league.matches) {
        items.add(MatchCard(match: match, onTap: () => onMatchTap(match.id)));
      }
    }
    return ListView(
      padding: const EdgeInsets.only(bottom: 16),
      children: items,
    );
  }
}
