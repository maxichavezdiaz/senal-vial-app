import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/senal_repository.dart';
import '../../data/senal_vial.dart';

class InspectionFormPage extends StatefulWidget {
  const InspectionFormPage({
    super.key,
    required this.signal,
    required this.user,
    required this.repository,
  });

  final SenalVial signal;
  final User user;
  final SenalRepository repository;

  @override
  State<InspectionFormPage> createState() => _InspectionFormPageState();
}

class _InspectionFormPageState extends State<InspectionFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _observation = TextEditingController();
  final _recommendation = TextEditingController();
  final _picker = ImagePicker();
  final List<String> _states = const ['Bueno', 'Regular', 'Malo'];

  String _state = 'Bueno';
  XFile? _photo;
  bool _saving = false;
  String? _error;

  @override
  void dispose() {
    _observation.dispose();
    _recommendation.dispose();
    super.dispose();
  }

  Future<void> _takePhoto() async {
    try {
      final image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 78,
        maxWidth: 1600,
      );
      if (!mounted || image == null) return;
      setState(() {
        _photo = image;
        _error = null;
      });
    } catch (_) {
      if (mounted) {
        setState(
          () => _error =
              'No se pudo abrir la cámara. Revisa el permiso de cámara en Ajustes.',
        );
      }
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      await widget.repository.createInspection(
        uid: widget.user.uid,
        email: widget.user.email ?? '',
        signalId: widget.signal.id,
        estado: _state,
        observacion: _observation.text,
        recomendacion: _recommendation.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Inspección guardada correctamente.')),
      );
      Navigator.pop(context);
    } on FirebaseException catch (error) {
      if (mounted) {
        setState(
          () => _error =
              'Firebase no pudo guardar: ${error.message ?? error.code}',
        );
      }
    } catch (_) {
      if (mounted) {
        setState(
          () => _error =
              'No se pudo guardar. Revisa la conexión y las reglas de Firestore.',
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva inspección')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              widget.signal.codigo,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 18),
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
            const SizedBox(height: 14),
            TextFormField(
              controller: _observation,
              minLines: 3,
              maxLines: 5,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Observación técnica',
              ),
              validator: (value) => (value?.trim().isEmpty ?? true)
                  ? 'Escribe una observación.'
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _recommendation,
              minLines: 2,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Recomendación (opcional)',
              ),
            ),
            const SizedBox(height: 18),
            OutlinedButton.icon(
              onPressed: _saving ? null : _takePhoto,
              icon: const Icon(Icons.camera_alt),
              label: Text(
                _photo == null ? 'Tomar fotografía' : 'Volver a tomarla',
              ),
            ),
            if (_photo != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  File(_photo!.path),
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Text(
                  'Vista previa temporal: la foto no se guarda al registrar la inspección.',
                ),
              ),
              TextButton.icon(
                onPressed: _saving ? null : () => setState(() => _photo = null),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Quitar fotografía'),
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 14),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: _saving
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save),
              label: Text(_saving ? 'Guardando...' : 'Guardar inspección'),
            ),
          ],
        ),
      ),
    );
  }
}
