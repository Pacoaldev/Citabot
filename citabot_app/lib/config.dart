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

  // Google Play "Deceptive Claims" compliance: official government sources the
  // app's appointment information refers to, and the non-affiliation disclaimer.
  static const String legalDisclaimer =
      'Citabot es una aplicación independiente. No está asociada, patrocinada ni '
      'avalada por la Dirección General de Tráfico (DGT), ningún ministerio, '
      'comunidad autónoma, ayuntamiento ni ninguna otra entidad pública, y no '
      'presta servicios públicos en su nombre. La información de estaciones, '
      'servicios y fechas disponibles se ofrece solo como ayuda para localizar '
      'citas y puede no coincidir con la información oficial; consulta y realiza '
      'siempre la reserva en los canales oficiales indicados abajo.';

  static const String shortDisclaimer =
      'App independiente y no oficial. No representamos a ninguna entidad pública.';

  static const List<Map<String, String>> officialSources = [
    {
      'name': 'DGT - Estaciones ITV (Ministerio del Interior)',
      'url':
          'https://www.dgt.es/conoce-la-dgt/con-quien-trabajamos/itv/index.html',
    },
    {
      'name': 'Punto de Acceso General (Administración General del Estado)',
      'url': 'https://sede.administracion.gob.es',
    },
    {
      'name': 'Junta de Andalucía - Cita para la ITV',
      'url':
          'https://www.juntadeandalucia.es/organismos/universidadindustriaenergiaeinnovacion/areas/industria/vehiculos/paginas/inspeccion-itv.html',
    },
    {
      'name': 'Gobierno de Aragón - ITV, concertación de cita previa',
      'url': 'https://www.aragon.es/es/itv/concertacion-cita-previa',
    },
    {
      'name': 'Junta de Extremadura - Cita Previa ITV',
      'url': 'https://itvcitaprevia.juntaex.es/',
    },
  ];
}
