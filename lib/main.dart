import 'package:flutter/material.dart';

import 'app.dart';
import 'core/config/api_config.dart';
import 'core/network/dio_client.dart';
import 'features/match_detail/data/datasources/match_detail_remote_data_source.dart';
import 'features/match_detail/data/repositories/match_detail_repository_impl.dart';
import 'features/match_detail/domain/usecases/get_match_detail.dart';
import 'features/matches/data/datasources/matches_remote_data_source.dart';
import 'features/matches/data/repositories/matches_repository_impl.dart';
import 'features/matches/domain/usecases/get_matches_by_date.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  if (ApiConfig.apiKey.isEmpty) {
    debugPrint(
      '[CONFIG] FOOTBALL_API_KEY está vacía. Ejecuta con '
      '--dart-define=FOOTBALL_API_KEY=tu_key',
    );
  }

  // Composición de dependencias (sin librerías extra).
  final dio = buildDioClient();

  final getMatchesByDate = GetMatchesByDate(
    MatchesRepositoryImpl(MatchesRemoteDataSource(dio)),
  );
  final getMatchDetail = GetMatchDetail(
    MatchDetailRepositoryImpl(MatchDetailRemoteDataSource(dio)),
  );

  runApp(
    FutbolApp(
      getMatchesByDate: getMatchesByDate,
      getMatchDetail: getMatchDetail,
    ),
  );
}
