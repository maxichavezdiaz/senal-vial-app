# Evidencia de APK release y AAB

Registro de los artefactos release probados. No subir el keystore, `android/key.properties`, contraseñas ni claves privadas.

## Datos de la ejecución

- Fecha: 2026-12-03.
- Versión de app: `0.1.0+1`.
- Tag: `v0.1.0`.
- Flutter/Dart: Flutter 3.35.5, Dart 3.9.2.
- Dispositivo/emulador: Medium Phone API 37.0 (`emulator-5554`).

## APK release

- Archivo: `build/app/outputs/flutter-apk/app-release.apk`.
- Tamaño: 66.106.706 bytes.
- SHA-256: `D4979E167EC279534C7D20D5313EE2FF1A732595D07505BEF861BFA413045934`.
- Firma: `apksigner verify --verbose --print-certs` terminó correctamente; firma v2 verificada, un firmante. SHA-256 del certificado: `454E19A9B62205DE0FD18B89CD5BD010DDAD197EC0F7C38CBF6FE55A404BE9C1`.
- Instalación e inicio: `adb install` terminó correctamente. La app release abrió en Medium Phone API 37.0.
- Flujos ejecutados y resultado: tras desplegar `firestore.rules` vigentes al proyecto `senal-vial`, se aprobaron en el APK release los casos **TC-01, TC-02, TC-03, TC-04, TC-07, TC-08, TC-09, TC-10, TC-11, TC-12, TC-13, TC-15, TC-16 y TC-17** (14/17). Quedan pendientes de probar con un QR físico/impreso y pulsación rápida en dispositivo real **TC-05, TC-06 y TC-14**.
- Evidencias visuales: capturas en `docs/evidencias/` (`TC-02-login-error.png` a `TC-17-cerrar-sesion.png` y `QR-visor-camara.png`).

## AAB firmado

- Archivo: `build/app/outputs/bundle/release/app-release.aab`.
- Tamaño: 54.009.772 bytes.
- SHA-256: `91648A7633061032D7806E6AD05EC69A9874D6ADE596BD4445505709CF62BA19`.
- Firma: `jarsigner -verify -verbose -certs` terminó con código 0 y mostró `jar verified`. El certificado local es autofirmado; la firma del paquete se verificó correctamente.

## Estado

APK instalado, verificado y probado funcionalmente en emulador; AAB generado y verificado; `firestore.rules` publicadas en Firebase. Mantener los artefactos de entrega fuera de Git y adjuntar `app-release.apk` en el GitHub Release.
