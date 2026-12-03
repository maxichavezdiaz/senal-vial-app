import 'package:cloud_firestore/cloud_firestore.dart';

class SenalVial {
  const SenalVial({
    required this.id,
    required this.codigo,
    required this.tipo,
    required this.descripcion,
    required this.ubicacion,
    required this.estadoConservacion,
    required this.creadoPor,
    required this.codigoQR,
    this.fechaCreacion,
  });

  final String id;
  final String codigo;
  final String tipo;
  final String descripcion;
  final String ubicacion;
  final String estadoConservacion;
  final String creadoPor;
  final String codigoQR;
  final DateTime? fechaCreacion;

  factory SenalVial.fromDocument(
    QueryDocumentSnapshot<Map<String, dynamic>> document,
  ) => _fromData(document.id, document.data());

  factory SenalVial.fromSnapshot(
    DocumentSnapshot<Map<String, dynamic>> document,
  ) => _fromData(document.id, document.data() ?? <String, dynamic>{});

  static SenalVial _fromData(String id, Map<String, dynamic> data) {
    final rawDate = data['fechaCreacion'];
    return SenalVial(
      id: id,
      codigo: data['codigo'] as String? ?? id,
      tipo: data['tipo'] as String? ?? 'Sin tipo',
      descripcion: data['descripcion'] as String? ?? '',
      ubicacion: data['ubicacion'] as String? ?? '',
      estadoConservacion: data['estadoConservacion'] as String? ?? 'Sin estado',
      creadoPor: data['creadoPor'] as String? ?? '',
      codigoQR: data['codigoQR'] as String? ?? id,
      fechaCreacion: rawDate is Timestamp ? rawDate.toDate() : null,
    );
  }
}

String formatoFecha(DateTime? fecha) {
  if (fecha == null) return 'Fecha pendiente';
  final dia = fecha.day.toString().padLeft(2, '0');
  final mes = fecha.month.toString().padLeft(2, '0');
  final hora = fecha.hour.toString().padLeft(2, '0');
  final minuto = fecha.minute.toString().padLeft(2, '0');
  return '$dia/$mes/${fecha.year} $hora:$minuto';
}
