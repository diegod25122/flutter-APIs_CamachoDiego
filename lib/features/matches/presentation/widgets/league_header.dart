import 'package:flutter/material.dart';

import '../../domain/entities/league_matches.dart';

/// Encabezado de cada grupo de liga en la lista.
class LeagueHeader extends StatelessWidget {
  const LeagueHeader({super.key, required this.league});

  final LeagueMatches league;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
      child: Row(
        children: [
          Icon(Icons.emoji_events_outlined, size: 20, color: colorScheme.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              league.areaName == null
                  ? league.competitionName
                  : '${league.competitionName} · ${league.areaName}',
              style: textTheme.titleSmall?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
