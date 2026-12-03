# Evidencia de APK release y AAB

Completar después de generar e instalar artefactos reales. No subir el keystore, `android/key.properties`, contraseñas ni claves privadas.

## Datos de la ejecución

- Fecha: 2026-12-03.
- Versión de app: 0.1.0+1.
- Commit o tag: Pendiente; los archivos siguen preparados en el índice local de Git.
- Flutter/Dart: Flutter 3.35.5, Dart 3.9.2.
- Dispositivo/emulador y versión Android: Pendiente de instalar en un emulador de prueba.

## APK release

- Archivo: `build/app/outputs/flutter-apk/app-release.apk`.
- Tamaño: 66,106,706 bytes.
- SHA-256: `EBCED407DCEAF128AD29382DE724E0FF954C6606BE29848523E332F4E12E5B4A`.
- Firma: `apksigner verify --verbose --print-certs` terminó correctamente; firma v2 verificada, un firmante. SHA-256 del certificado: `454E19A9B62205DE0FD18B89CD5BD010DDAD197EC0F7C38CBF6FE55A404BE9C1`.
- Instalación e inicio: Pendiente en un dispositivo de prueba. El primer intento en `emulator-5554` fue rechazado con `INSTALL_FAILED_UPDATE_INCOMPATIBLE` porque ya tenía instalada la versión debug firmada con otra clave. No se desinstaló ni se modificó la app existente.
- Flujos ejecutados y resultado: Pendiente.
- Evidencia visual: Pendiente.

## AAB firmado

- Archivo: `build/app/outputs/bundle/release/app-release.aab`.
- Tamaño: 54,009,227 bytes.
- SHA-256: `D8F5F5051FBCD347696089AE42475F6A0240C22610EBE9E27862D15977DEE371`.
- Firma: `jarsigner -verify -verbose -certs` terminó con código 0 y mostró `jar verified`. El certificado local es autofirmado, por eso Java informa que no forma una cadena de confianza pública; la firma del paquete se verificó correctamente.
- Evidencia de generación/verificación: Este registro y los hashes anteriores.

## Estado

APK y AAB generados y con firma verificada. Falta instalar el APK release y probar los flujos principales. Mantener los artefactos de entrega y el registro según la pauta del curso; nunca adjuntar la clave privada o sus contraseñas.
