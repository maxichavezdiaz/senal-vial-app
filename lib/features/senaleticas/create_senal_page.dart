import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import '../../data/senal_repository.dart';

class CreateSenalPage extends StatefulWidget {
  const CreateSenalPage({
    super.key,
    required this.uid,
    required this.repository,
  });
  final String uid;
  final SenalRepository repository;

  @override
  State<CreateSenalPage> createState() => _CreateSenalPageState();
}

class _CreateSenalPageState extends State<CreateSenalPage> {
  final _formKey = GlobalKey<FormState>();
  final _description = TextEditingController();
  final _location = TextEditingController();
  final List<String> _types = const [
    'Preventiva',
    'Reglamentaria',
    'Informativa',
  ];
  final List<String> _states = const ['Bueno', 'Regular', 'Malo'];

  String _type = 'Preventiva';
  String _state = 'Bueno';
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _description.dispose();
    _location.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await widget.repository.createSignal(
        uid: widget.uid,
        tipo: _type,
        descripcion: _description.text,
        ubicacion: _location.text,
        estado: _state,
      );
      if (mounted) Navigator.pop(context);
    } on FirebaseException catch (error) {
      if (mounted) {
        setState(
          () => _error =
              'Firebase rechazó el registro: ${error.message ?? error.code}',
        );
      }
    } catch (_) {
      if (mounted) setState(() => _error = 'No se pudo guardar la señalética.');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) return 'Completa este campo.';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva señalética')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _description,
              decoration: const InputDecoration(labelText: 'Descripción'),
              textCapitalization: TextCapitalization.sentences,
              validator: _required,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _type,
              decoration: const InputDecoration(labelText: 'Tipo de señal'),
              items: _types
                  .map(
                    (type) => DropdownMenuItem(value: type, child: Text(type)),
                  )
                  .toList(),
              onChanged: _saving
                  ? null
                  : (value) => setState(() => _type = value!),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _location,
              decoration: const InputDecoration(labelText: 'Ubicación'),
              textCapitalization: TextCapitalization.sentences,
              validator: _required,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _state,
              decoration: const InputDecoration(
                labelText: 'Estado de conservación',
              ),
              items: _states
                  .map(
                    (state) =>
                        DropdownMenuItem(value: state, child: Text(state)),
                  )
                  .toList(),
              onChanged: _saving
                  ? null
                  : (value) => setState(() => _state = value!),
            ),
            if (_error != null) ...[
              const SizedBox(height: 14),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save),
              label: Text(_saving ? 'Guardando...' : 'Guardar señalética'),
            ),
          ],
        ),
      ),
    );
  }
}
