import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../data/senal_repository.dart';
import '../../data/senal_vial.dart';
import '../inspecciones/inspection_form_page.dart';

class SenalDetailPage extends StatelessWidget {
  const SenalDetailPage({
    super.key,
    required this.signal,
    required this.user,
    required this.repository,
  });

  final SenalVial signal;
  final User user;
  final SenalRepository repository;

  Future<void> _openInspection(BuildContext context, SenalVial current) async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) => InspectionFormPage(
          signal: current,
          user: user,
          repository: repository,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
      stream: repository.watchSignal(signal.id),
      builder: (context, snapshot) {
        final current = snapshot.hasData && snapshot.data!.exists
            ? SenalVial.fromSnapshot(snapshot.data!)
            : signal;

        return Scaffold(
          appBar: AppBar(title: const Text('Ficha de señalética')),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        current.codigo,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(current.tipo),
                      const SizedBox(height: 12),
                      Text(current.descripcion),
                      const SizedBox(height: 8),
                      Text('Ubicación: ${current.ubicacion}'),
                      const SizedBox(height: 8),
                      Chip(
                        label: Text('Estado: ${current.estadoConservacion}'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              FilledButton.icon(
                onPressed: () => _openInspection(context, current),
                icon: const Icon(Icons.assignment_add),
                label: const Text('Registrar inspección'),
              ),
              const SizedBox(height: 20),
              Text('Historial', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              _InspectionHistory(
                uid: user.uid,
                signalId: current.id,
                repository: repository,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _InspectionHistory extends StatelessWidget {
  const _InspectionHistory({
    required this.uid,
    required this.signalId,
    required this.repository,
  });

  final String uid;
  final String signalId;
  final SenalRepository repository;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<QueryDocumentSnapshot<Map<String, dynamic>>>>(
      stream: repository.watchInspections(uid, signalId),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Text('No se pudo cargar el historial.'),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final records = snapshot.data ?? [];
        if (records.isEmpty) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Todavía no hay inspecciones para esta señalética.'),
          );
        }

        return Column(
          children: records.map((document) {
            final data = document.data();
            final rawDate = data['fechaHora'];
            final date = rawDate is Timestamp ? rawDate.toDate() : null;
            final state = data['estadoConservacion'] as String? ?? 'Sin estado';
            final observation = data['observacion'] as String? ?? '';
            final recommendation = data['recomendacion'] as String? ?? '';

            return Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$state · ${formatoFecha(date)}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(observation),
                    if (recommendation.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text('Recomendación: $recommendation'),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
