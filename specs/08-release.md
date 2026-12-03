# Plan de versión y entrega

## Versión

Señal Vial 0.1.0+1; Android. Sigue siendo una versión de trabajo hasta compilar e instalar el release.

## Firma local

La clave release ya se generó en `android/key.jks` con alias `senal_vial_release`. `android/key.properties` configura Gradle y ambos archivos están ignorados por Git. La ruta se resuelve desde la raíz de `android/`.

Haz una copia de seguridad segura de ambos archivos. Si se pierden, no se podrá firmar una actualización con esta misma clave. No subas la clave, `key.properties` ni sus contraseñas al repositorio, una Release, capturas o el informe.

## Construcción

Desde la raíz del proyecto, con Firebase configurado localmente:

```powershell
flutter pub get
flutter build apk --release
flutter build appbundle --release
```

Flutter suele dejar el APK en `build/app/outputs/flutter-apk/app-release.apk` y el AAB bajo `build/app/outputs/bundle/release/`. Confirma el nombre exacto que produjo esta versión de Flutter antes de registrar hashes.

## Verificación y evidencia

Después de compilar:

1. Verifica la firma del APK con `apksigner verify --verbose --print-certs <archivo.apk>`.
2. Instala el APK release en el emulador o teléfono y ejecuta los flujos principales.
3. Verifica el AAB con `jarsigner -verify -verbose -certs <archivo.aab>`; `apksigner` no verifica ni firma AAB.
4. Anota fecha, versión, nombres, tamaños, SHA-256, resultado de las verificaciones, dispositivo y resultado de instalación en `docs/evidencias/release.md`. No pegues contraseñas ni guardes la salida que las exponga.

**Estado actual:** APK release y AAB generados el 2026-12-03 y sus firmas verificadas. Falta instalar y probar el APK release; consulta tamaños, hashes y resultados en `docs/evidencias/release.md`.

## Pendiente para la entrega

- Completar y registrar la prueba del APK y la verificación del AAB.
- Crear tag y GitHub Release reales y adjuntar el APK release.
- Completar evidencias, matriz de pruebas y capturas reales.
- Confirmar en Firebase Console que las reglas publicadas coinciden con `firestore.rules`; el estudiante ya informó que las publicó.

No versionar keystore, `key.properties`, credenciales, tokens ni cuentas de servicio.
