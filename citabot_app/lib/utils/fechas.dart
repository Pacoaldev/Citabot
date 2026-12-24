/// Extracts the available dates/times from a decoded `/itv/fechas` response.
List<Map<String, dynamic>> construirFechasDisponibles(
  dynamic decodedBody, {
  required dynamic storeId,
  required dynamic serviceId,
}) {
  final fechas = decodedBody is Map
      ? decodedBody['fechas_horas'] as List<dynamic>?
      : null;
  if (fechas == null) return [];

  final resultado = <Map<String, dynamic>>[];
  for (final f in fechas) {
    final fecha = f['fecha'] ?? '';
    final hora = f['hora'] ?? '';
    if (fecha is String &&
        fecha.isNotEmpty &&
        hora is String &&
        hora.isNotEmpty) {
      resultado.add({
        'fecha': fecha,
        'hora': hora,
        'store': storeId,
        'service': serviceId,
      });
    }
  }
  return resultado;
}

/// Groups appointments by date, preserving the original order.
Map<String, List<Map<String, dynamic>>> agruparFechasPorDia(
  List<Map<String, dynamic>> citas,
) {
  final fechasPorDia = <String, List<Map<String, dynamic>>>{};
  for (final cita in citas) {
    final fecha = cita['fecha'];
    if (fecha is! String || fecha.isEmpty) continue;
    fechasPorDia.putIfAbsent(fecha, () => []).add(cita);
  }
  return fechasPorDia;
}
