class Config {
  // Backend URL configuration
  static const bool isProduction =
      true; // Change to false for local development

  // Notification settings
  static const bool enableNotifications =
      true; // Set to false to disable push notifications

  static const String _localUrl = 'http://10.0.2.2:8000';
  static const String _productionUrl =
      'https://citabot.onrender.com'; // Your actual Render URL

  static String get baseUrl => isProduction ? _productionUrl : _localUrl;

  // API endpoints
  static String get estacionesUrl => '$baseUrl/itv/estaciones';
  static String get serviciosUrl => '$baseUrl/itv/servicios';
  static String get fechasUrl => '$baseUrl/itv/fechas';
  static String get registerTokenUrl => '$baseUrl/register-token';

  // Google Mobile Ads
  static const String bannerAdUnitId = 'ca-app-pub-9610124391381160/2707419077';

  // External reservation site (SITVAL)
  static String reservaUrl({
    required String store,
    required String service,
    required String date,
  }) => 'https://citaitvsitval.com/?store=$store&service=$service&date=$date';

  // Note: installation/usage tracking endpoints removed
}
