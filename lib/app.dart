import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'features/match_detail/domain/usecases/get_match_detail.dart';
import 'features/match_detail/presentation/pages/match_detail_page.dart';
import 'features/matches/domain/usecases/get_matches_by_date.dart';
import 'features/matches/presentation/pages/home_page.dart';

class FutbolApp extends StatelessWidget {
  const FutbolApp({
    super.key,
    required this.getMatchesByDate,
    required this.getMatchDetail,
  });

  final GetMatchesByDate getMatchesByDate;
  final GetMatchDetail getMatchDetail;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fútbol Hoy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B6E4F)),
        useMaterial3: true,
      ),
      // DatePicker y textos del sistema en español.
      locale: const Locale('es'),
      supportedLocales: const [Locale('es'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: HomePage(
        getMatchesByDate: getMatchesByDate,
        detailPageBuilder: (matchId) => MatchDetailPage(
          matchId: matchId,
          getMatchDetail: getMatchDetail,
        ),
      ),
    );
  }
}
