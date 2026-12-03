import 'package:flutter/material.dart';
import '../../data/senal_repository.dart';
import '../../data/senal_vial.dart';

class SenalListPage extends StatelessWidget {
  const SenalListPage({
    super.key,
    required this.uid,
    required this.repository,
    required this.onOpen,
  });
  final String uid;
  final SenalRepository repository;
  final ValueChanged<SenalVial> onOpen;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<SenalVial>>(
      stream: repository.watchSignals(uid),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const _MessageView(
            icon: Icons.cloud_off,
            message:
                'No se pudieron cargar las señaléticas. Revisa la conexión y las reglas de Firestore.',
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final signals = snapshot.data ?? [];
        if (signals.isEmpty) {
          return const _MessageView(
            icon: Icons.traffic,
            message:
                'Aún no hay señaléticas. Usa “Nueva señal” para registrar la primera.',
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
          itemCount: signals.length,
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final signal = signals[index];
            return Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.traffic)),
                title: Text('${signal.codigo} · ${signal.tipo}'),
                subtitle: Text(
                  '${signal.descripcion}\n${signal.ubicacion} · ${signal.estadoConservacion}',
                ),
                isThreeLine: true,
                trailing: const Icon(Icons.chevron_right),
                onTap: () => onOpen(signal),
              ),
            );
          },
        );
      },
    );
  }
}

class _MessageView extends StatelessWidget {
  const _MessageView({required this.icon, required this.message});
  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 54, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 14),
            Text(message, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
