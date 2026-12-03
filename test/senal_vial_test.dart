import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:senal_vial_mobile/app/app_theme.dart';
import 'package:senal_vial_mobile/data/senal_vial.dart';
import 'package:senal_vial_mobile/features/auth/auth_page.dart';

void main() {
  group('SenalVial model and helpers', () {
    test('formatoFecha returns fallback when date is null', () {
      expect(formatoFecha(null), 'Fecha pendiente');
    });

    test('formatoFecha formats day, month, year and time with zero padding', () {
      final date = DateTime(2026, 12, 3, 5, 7);
      expect(formatoFecha(date), '03/12/2026 05:07');
    });

    test('SenalVial stores required properties', () {
      const signal = SenalVial(
        id: 'abc123',
        codigo: 'SIG-abc123',
        tipo: 'Preventiva',
        descripcion: 'Curva peligrosa',
        ubicacion: 'Ruta 5 Km 12',
        estadoConservacion: 'Bueno',
        creadoPor: 'uid-1',
        codigoQR: 'abc123',
      );

      expect(signal.id, 'abc123');
      expect(signal.codigo, 'SIG-abc123');
      expect(signal.tipo, 'Preventiva');
      expect(signal.estadoConservacion, 'Bueno');
    });
  });

  group('SenalVialTheme', () {
    test('uses institutional palette colors', () {
      expect(SenalVialTheme.navy, const Color(0xFF173B63));
      expect(SenalVialTheme.teal, const Color(0xFF19B7A5));
      expect(SenalVialTheme.amber, const Color(0xFFF2A541));
      expect(SenalVialTheme.background, const Color(0xFFEAF1F7));
    });
  });

  group('AuthPage form validation', () {
    testWidgets('shows validation errors on empty login submit', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(theme: SenalVialTheme.light, home: const AuthPage()),
      );

      await tester.tap(find.widgetWithText(FilledButton, 'Iniciar sesión'));
      await tester.pump();

      expect(find.text('Ingresa el correo.'), findsOneWidget);
      expect(find.text('Ingresa la contraseña.'), findsOneWidget);
    });

    testWidgets('validates email format and registration fields', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(theme: SenalVialTheme.light, home: const AuthPage()),
      );

      await tester.tap(
        find.widgetWithText(TextButton, 'Crear una cuenta técnica'),
      );
      await tester.pump();

      expect(
        find.byKey(const ValueKey('technicianNameField')),
        findsOneWidget,
      );

      await tester.enterText(
        find.byKey(const ValueKey('emailField')),
        'correo-invalido',
      );
      await tester.enterText(find.byKey(const ValueKey('passwordField')), '123');

      await tester.tap(
        find.widgetWithText(FilledButton, 'Crear cuenta técnica'),
      );
      await tester.pump();

      expect(find.text('Ingresa tu nombre.'), findsOneWidget);
      expect(find.text('Escribe un correo válido.'), findsOneWidget);
      expect(find.text('Usa al menos 6 caracteres.'), findsOneWidget);
    });
  });
}
