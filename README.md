# Fútbol Hoy (futbol_app)

App Flutter que consume football-data.org (v4) y cubre HU-01, HU-02 y HU-03.
Stack: Flutter · Dio · Navigator.push · FutureBuilder · Clean Architecture con vertical slicing.

## 1. Crear el proyecto y copiar los archivos

```bash
flutter create --org com.esfot --platforms android futbol_app
cd futbol_app
```

Copia encima el contenido de este zip (reemplaza cuando pregunte):
`pubspec.yaml`, `lib/`, `test/`, `assets/`.

## 2. Permiso de internet (obligatorio para el APK)

En `android/app/src/main/AndroidManifest.xml`, antes de `<application`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

Opcional, nombre visible de la app: en ese mismo archivo cambia
`android:label="futbol_app"` por `android:label="Fútbol Hoy"`.

## 3. Dependencias, ícono y pruebas

```bash
flutter pub get
dart run flutter_launcher_icons
flutter analyze
flutter test
```

## 4. Ejecutar y generar el APK

La API key se pide gratis en https://www.football-data.org/client/register
y se pasa al compilar (no va en el código):

```bash
flutter run --dart-define=FOOTBALL_API_KEY=TU_KEY
flutter build apk --release --dart-define=FOOTBALL_API_KEY=TU_KEY
```

APK: `build/app/outputs/flutter-apk/app-release.apk`

## Estructura (vertical slicing)

```
lib/
  main.dart                         composición de dependencias
  app.dart                          MaterialApp (español)
  core/
    config/api_config.dart          base URL, key, timeouts (15 s)
    network/dio_client.dart         Dio + header X-Auth-Token + log en consola
    error/                          AppException + mapeo de errores
    utils/                          fechas locales, marcador o 'vs'
    widgets/                        carga, mensaje vacío, error
  features/
    matches/        HU-01 + HU-02   home, DatePicker, lista agrupada por liga
      domain/ data/ presentation/
    match_detail/   HU-03           detalle por id
      domain/ data/ presentation/
```

## Trazabilidad HU → código

| Criterio | Dónde |
|---|---|
| HU-01 E1 partidos del día local agrupados por liga | `get_matches_by_date.dart`, `home_page.dart`, `match_card.dart` |
| HU-01 E2 'No hay partidos programados en esta fecha' | `home_page.dart` + `message_view.dart` |
| HU-01 E3 error con tipo y código + consola | `error_mapper.dart`, `error_view.dart`, `dio_client.dart` |
| HU-01 E4 indicador circular | `loading_view.dart` |
| HU-02 E1/E2 DatePicker + fecha visible | `home_page.dart` (`_pickDate`, AppBar) |
| HU-02 E3 rango ±30 días incluidos | `home_page.dart` (`firstDate` / `lastDate`) |
| HU-02 E4 cerrar sin elegir no cambia nada | `home_page.dart` (`picked == null`) |
| HU-03 E1 Navigator.push + consulta por id | `home_page.dart` (`_openDetail`), `match_detail_page.dart` |
| HU-03 E2 info completa / 'Estadio: No disponible' | `match_detail_page.dart` |
| HU-03 E3 volver sin llamar a la API | Future guardado en el estado de `home_page.dart` |
| HU-03 E4 sin jornada no se muestra | `match_detail_page.dart` (`if (match.matchday != null)`) |
