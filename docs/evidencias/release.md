# Evidencia de APK release y AAB

Registro de los artefactos release probados. No subir el keystore, `android/key.properties`, contraseñas ni claves privadas.

## Datos de la ejecución

- Fecha: 2026-12-03.
- Versión de app: 0.1.0+1.
- Commit o tag: `v0.1.0` (etiqueta prevista para esta versión de entrega).
- Flutter/Dart: Flutter 3.35.5, Dart 3.9.2.
- Dispositivo/emulador: Medium Phone API 37.0 (`emulator-5554`).

## APK release

- Archivo: `build/app/outputs/flutter-apk/app-release.apk`.
- Tamaño: 66,106,706 bytes.
- SHA-256: `D4979E167EC279534C7D20D5313EE2FF1A732595D07505BEF861BFA413045934`.
- Firma: `apksigner verify --verbose --print-certs` terminó correctamente; firma v2 verificada, un firmante. SHA-256 del certificado: `454E19A9B62205DE0FD18B89CD5BD010DDAD197EC0F7C38CBF6FE55A404BE9C1`.
- Instalación e inicio: `adb install` terminó correctamente tras retirar la versión debug que tenía una firma distinta. La app release abrió en Medium Phone API 37.0 y mostró la pantalla de login.
- Flujos ejecutados y resultado: TC-03 aprobado (sin sesión muestra login); TC-12 aprobado (instalación e inicio release); TC-13 aprobado (validaciones vacías de login y registro, mensajes bajo el campo correcto). Los flujos autenticados y los que requieren cámara/QR siguen pendientes de ejecutar con una cuenta de prueba.
- Evidencia visual: [TC-13-release-validacion.png](TC-13-release-validacion.png), captura del formulario de registro en el emulador release.

## AAB firmado

- Archivo: `build/app/outputs/bundle/release/app-release.aab`.
- Tamaño: 54,009,772 bytes.
- SHA-256: `91648A7633061032D7806E6AD05EC69A9874D6ADE596BD4445505709CF62BA19`.
- Firma: `jarsigner -verify -verbose -certs` terminó con código 0 y mostró `jar verified`. El certificado local es autofirmado, por eso Java informa que no forma una cadena de confianza pública; la firma del paquete se verificó correctamente.
- Evidencia de generación/verificación: Este registro y los hashes anteriores.

## Estado

APK instalado e iniciado; AAB generado. Las firmas se verificaron y los hashes corresponden a los artefactos de esta compilación. Los flujos que requieren credenciales de una cuenta Firebase de prueba quedan pendientes. Mantener los artefactos de entrega y el registro según la pauta del curso; nunca adjuntar la clave privada o sus contraseñas.
