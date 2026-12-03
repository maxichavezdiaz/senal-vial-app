# Plan de versión y entrega

## Versión

Señal Vial `0.1.0+1` (tag local `v0.1.0`); Android (`applicationId`: `cl.ceduc.senal_vial`).

## Firma local

La clave release está generada localmente en `android/key.jks` con alias `senal_vial_release` y configurada en `android/key.properties` (ambos ignorados por Git). Mantener una copia de seguridad privada fuera del repositorio.

## Construcción

Desde la raíz del proyecto, con Firebase configurado localmente:

```powershell
flutter pub get
flutter build apk --release
flutter build appbundle --release
```

Artefactos generados:
- APK release: `build/app/outputs/flutter-apk/app-release.apk`
- AAB firmado: `build/app/outputs/bundle/release/app-release.aab`

## Verificación y evidencia

1. APK release verificado con `apksigner verify --verbose --print-certs` (firma v2 válida, 1 firmante).
2. APK release instalado y probado en `Medium Phone API 37.0` (`emulator-5554`).
3. AAB firmado verificado con `jarsigner -verify -verbose -certs` (`jar verified`).
4. Detalles completos, tamaños y hashes SHA-256 registrados en `docs/evidencias/release.md`.

## Estado para entrega final

- **Completado**: compilación y verificación de APK/AAB, despliegue de `firestore.rules` al proyecto `senal-vial`, pruebas funcionales en emulador (14/17 casos aprobados con evidencias), pruebas unitarias/widget (`test/senal_vial_test.dart`), kit gráfico completo con capturas reales (`KIT_PUBLICACION_APP/` y `assets/store_listing/`).
- **Pendiente de acción en GitHub / dispositivo físico**: publicar los últimos commits con `git push`, crear el GitHub Release en `https://github.com/maxichavezdiaz/senal-vial-app/releases` adjuntando `app-release.apk`, y ejecutar la prueba con QR impreso en dispositivo físico (`TC-05`, `TC-06`, `TC-14`).

No versionar keystore, `key.properties`, credenciales, tokens ni cuentas de servicio.
