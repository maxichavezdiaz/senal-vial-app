import 'package:cloud_firestore/cloud_firestore.dart';

import 'senal_vial.dart';

class SenalRepository {
  SenalRepository({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _signals =>
      _firestore.collection('senales_viales');
  CollectionReference<Map<String, dynamic>> get _inspections =>
      _firestore.collection('inspecciones');

  Stream<List<SenalVial>> watchSignals(String uid) {
    return _signals.where('creadoPor', isEqualTo: uid).snapshots().map((
      snapshot,
    ) {
      final signals = snapshot.docs.map(SenalVial.fromDocument).toList();
      signals.sort((a, b) {
        final first = b.fechaCreacion ?? DateTime.fromMillisecondsSinceEpoch(0);
        final second =
            a.fechaCreacion ?? DateTime.fromMillisecondsSinceEpoch(0);
        return first.compareTo(second);
      });
      return signals;
    });
  }

  Future<SenalVial?> findByQr(String uid, String rawValue) async {
    final code = rawValue.trim();
    if (code.isEmpty) return null;
    final snapshot = await _signals.where('creadoPor', isEqualTo: uid).get();
    for (final document in snapshot.docs) {
      final signal = SenalVial.fromDocument(document);
      if (signal.id == code ||
          signal.codigoQR == code ||
          signal.codigo == code) {
        return signal;
      }
    }
    return null;
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> watchSignal(String id) =>
      _signals.doc(id).snapshots();

  Stream<List<QueryDocumentSnapshot<Map<String, dynamic>>>> watchInspections(
    String uid,
    String signalId,
  ) {
    return _inspections
        .where('senaleticaId', isEqualTo: signalId)
        .where('tecnicoUid', isEqualTo: uid)
        .snapshots()
        .map((snapshot) {
          final records = snapshot.docs.toList();
          records.sort((a, b) {
            final aDate = a.data()['fechaHora'];
            final bDate = b.data()['fechaHora'];
            final aTime = aDate is Timestamp ? aDate.millisecondsSinceEpoch : 0;
            final bTime = bDate is Timestamp ? bDate.millisecondsSinceEpoch : 0;
            return bTime.compareTo(aTime);
          });
          return records;
        });
  }

  Future<String> createSignal({
    required String uid,
    required String tipo,
    required String descripcion,
    required String ubicacion,
    required String estado,
  }) async {
    final document = _signals.doc();
    await document.set({
      'codigo': 'SIG-${document.id}',
      'codigoQR': document.id,
      'tipo': tipo,
      'descripcion': descripcion.trim(),
      'ubicacion': ubicacion.trim(),
      'estadoConservacion': estado,
      'creadoPor': uid,
      'fechaCreacion': FieldValue.serverTimestamp(),
      'activa': true,
    });
    return document.id;
  }

  Future<String> createInspection({
    required String uid,
    required String email,
    required String signalId,
    required String estado,
    required String observacion,
    required String recomendacion,
  }) async {
    final inspection = _inspections.doc();
    final signal = _signals.doc(signalId);
    await _firestore.runTransaction((transaction) async {
      final signalSnapshot = await transaction.get(signal);
      if (!signalSnapshot.exists ||
          signalSnapshot.data()?['creadoPor'] != uid) {
        throw StateError('No se encontró una señalética autorizada.');
      }
      transaction.set(inspection, {
        'senaleticaId': signalId,
        'tecnicoUid': uid,
        'tecnicoEmail': email,
        'fechaHora': FieldValue.serverTimestamp(),
        'estadoConservacion': estado,
        'observacion': observacion.trim(),
        'recomendacion': recomendacion.trim(),
      });
      transaction.update(signal, {
        'estadoConservacion': estado,
        'actualizadoEn': FieldValue.serverTimestamp(),
      });
    });
    return inspection.id;
  }
}
