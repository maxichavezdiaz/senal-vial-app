import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});
  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _creatingAccount = false;
  bool _saving = false;
  String? _errorMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _errorMessage = null;
    });
    try {
      final auth = FirebaseAuth.instance;
      if (_creatingAccount) {
        final result = await auth.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
        await result.user?.updateDisplayName(_nameController.text.trim());
      } else {
        await auth.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        );
      }
      // _AuthGate escucha authStateChanges y abre la vista protegida.
    } on FirebaseAuthException catch (error) {
      if (mounted) setState(() => _errorMessage = _messageFor(error.code));
    } catch (_) {
      if (mounted) {
        setState(
          () => _errorMessage =
              'No se pudo completar la operación. Revisa tu conexión.',
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String _messageFor(String code) {
    switch (code) {
      case 'email-already-in-use':
        return 'Ese correo ya tiene una cuenta.';
      case 'invalid-email':
        return 'Escribe un correo válido.';
      case 'weak-password':
        return 'La contraseña debe tener al menos 6 caracteres.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'Correo o contraseña incorrectos.';
      case 'network-request-failed':
        return 'No hay conexión. Revisa Internet e inténtalo otra vez.';
      case 'too-many-requests':
        return 'Hubo muchos intentos. Espera un momento.';
      default:
        return 'Firebase no pudo completar la operación ($code).';
    }
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Ingresa el correo.';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'Escribe un correo válido.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final title = _creatingAccount ? 'Crear cuenta técnica' : 'Iniciar sesión';
    return Scaffold(
      appBar: AppBar(title: const Text('Señal Vial')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.traffic, size: 76, color: Color(0xFFF2A541)),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 24),
                  if (_creatingAccount) ...[
                    TextFormField(
                      key: const ValueKey('technicianNameField'),
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Nombre del técnico',
                      ),
                      validator: (value) => (value?.trim().isEmpty ?? true)
                          ? 'Ingresa tu nombre.'
                          : null,
                    ),
                    const SizedBox(height: 14),
                  ],
                  TextFormField(
                    key: const ValueKey('emailField'),
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Correo electrónico',
                    ),
                    validator: _validateEmail,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    key: const ValueKey('passwordField'),
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Contraseña'),
                    validator: (value) {
                      final password = value ?? '';
                      if (password.isEmpty) return 'Ingresa la contraseña.';
                      if (_creatingAccount && password.length < 6) {
                        return 'Usa al menos 6 caracteres.';
                      }
                      return null;
                    },
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 14),
                    Text(
                      _errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _saving ? null : _submit,
                    child: Text(_saving ? 'Conectando...' : title),
                  ),
                  TextButton(
                    onPressed: _saving
                        ? null
                        : () => setState(() {
                            _creatingAccount = !_creatingAccount;
                            _errorMessage = null;
                          }),
                    child: Text(
                      _creatingAccount
                          ? 'Ya tengo una cuenta'
                          : 'Crear una cuenta técnica',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
