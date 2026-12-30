# Changelog

## [1.0.26] - 2025-12-27 (versionCode 27)
### Añadido
- Pantalla "Fuentes oficiales" con el aviso de no afiliación y enlaces a las fuentes públicas originales (DGT, Punto de Acceso General y portales autonómicos de ITV).
- Acceso a esa pantalla desde la barra superior de Inicio y de Buscar Cita ITV.
- Aviso visible de app independiente y no oficial en la pantalla principal y en el diálogo de fechas disponibles.
### Corregido
- Cumplimiento de la política de afirmaciones engañosas de Google Play: se declara que la app no representa a ninguna entidad pública y se enlazan las fuentes gubernamentales.

## [1.0.25] - 2026-12-24 (versionCode 26)

### Corregido
- La baja de notificaciones ahora persiste tras cerrar y reabrir la app: ya no se vuelve a suscribir automáticamente.
- "Volver a suscribirse" informa correctamente si el registro del token falló.
- La búsqueda de fechas distingue un error de conexión de "sin fechas disponibles".
- Todas las peticiones de red tienen timeout y ya no bloquean la interfaz indefinidamente.

### Añadido
- Re-registro automático del token FCM cuando Firebase lo rota (`onTokenRefresh`).
- Indicador de carga al buscar fechas y bloqueo de solicitudes duplicadas.
- Tests de agrupación de fechas y de persistencia de preferencias de notificaciones.

### Mejorado
- Pantalla principal desplazable con `SafeArea`: sin solapamientos con las barras del sistema ni con el banner.
- Notificaciones locales unificadas en un único servicio para foreground y background.
- Estilos de `AppBar` centralizados en el tema.
- ID de anuncio y URL de reserva centralizados en `Config`.

### Seguridad
- Eliminado el token FCM visible en la pantalla principal.
