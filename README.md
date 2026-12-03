# Señal Vial

Aplicación Flutter Android para técnicos que registran y consultan señaléticas viales, las identifican mediante código QR y documentan inspecciones de conservación. Firebase Authentication gestiona el acceso y Cloud Firestore almacena señaléticas e inspecciones.

## Alcance implementado y exclusiones

- **Implementado**:
  - Registro, inicio y cierre de sesión con Firebase Authentication (`AuthPage`, `_AuthGate`).
  - Consulta en tiempo real de señaléticas propias desde Cloud Firestore (`senales_viales`) y ficha de detalle.
  - Creación de señaléticas con validaciones controladas (`Preventiva`, `Reglamentaria`, `Informativa`; estado `Bueno`, `Regular`, `Malo`) y código QR resoluble.
  - Escáner QR con cámara (`mobile_scanner`) y manejo de errores.
  - Registro de inspecciones mediante transacción en Firestore (`inspecciones` + actualización coordinada del estado en `senales_viales`) con historial ordenado de más reciente a más antigua.
  - Captura de fotografía opcional con cámara (`image_picker`) como vista previa temporal en pantalla.
- **Excluido por alcance del curso**:
  - Firebase Storage y almacenamiento remoto de fotografías (la foto solo se previsualiza localmente).
  - Modo offline/sincronización, generación/descarga de QR dentro de la app y gestión de roles administrativos.

## Requisitos y tecnologías

- Flutter 3.35.5 / Dart 3.9.2 (`pubspec.yaml`).
- `firebase_core`, `firebase_auth`, `cloud_firestore`.
- `mobile_scanner` (lectura QR), `image_picker` (captura de fotografía temporal).
- `flutter_launcher_icons` (ícono Android generado desde `assets/icon/icon.png`).
- Android Studio / Android SDK, emulador o dispositivo Android con cámara.
- Proyecto Firebase `senal-vial`.

## Configurar Firebase y ejecutar

1. En Firebase Authentication, habilita el proveedor **Email/Password**.
2. Comprueba que Cloud Firestore esté creado en el proyecto `senal-vial`.
3. Si necesitas regenerar la configuración Android localmente, ejecuta `flutterfire configure --project=senal-vial --platforms=android` (app ID `cl.ceduc.senal_vial`).
4. Conserva `lib/firebase_options.dart` y `android/app/google-services.json` únicamente en tu copia local (ignorados por Git).
5. Despliega las reglas de Firestore desde la raíz:

```powershell
firebase deploy --only firestore:rules --project senal-vial
```

6. Ejecuta las pruebas y la aplicación:

```powershell
flutter pub get
flutter analyze
flutter test
flutter run
```

## Modelo Firestore y reglas de seguridad

- `senales_viales/{senaleticaId}`: `codigo`, `codigoQR`, `tipo`, `descripcion`, `ubicacion`, `estadoConservacion`, `creadoPor`, `fechaCreacion`, `activa`, `actualizadoEn` (opcional al actualizar estado).
- `inspecciones/{inspeccionId}`: `senaleticaId`, `tecnicoUid`, `tecnicoEmail`, `fechaHora`, `estadoConservacion`, `observacion`, `recomendacion`.
- `firestore.rules` exige usuario autenticado (`request.auth != null`), valida estrictamente los campos permitidos y restringe lectura y escritura al propietario (`creadoPor == request.auth.uid` / `tecnicoUid == request.auth.uid`), denegando el resto de rutas.
- Permiso requerido en `AndroidManifest.xml`: `android.permission.CAMERA`.

## APK release, AAB firmado y GitHub Release

El keystore local (`android/key.jks`) y `android/key.properties` están ignorados por Git y nunca deben subirse al repositorio. Ejemplo de configuración local de `android/key.properties` (valores ficticios):

```properties
storePassword=TU_STORE_PASSWORD
keyPassword=TU_KEY_PASSWORD
keyAlias=senal_vial_release
storeFile=key.jks
```

Comandos de compilación desde la raíz:

```powershell
flutter build apk --release
flutter build appbundle --release
```

Salidas generadas y verificadas:
- `build/app/outputs/flutter-apk/app-release.apk` (verificado con `apksigner`).
- `build/app/outputs/bundle/release/app-release.aab` (verificado con `jarsigner`).
- Repositorio y Releases: `https://github.com/maxichavezdiaz/senal-vial-app/releases` (etiqueta `v0.1.0`).

## Estructura del proyecto

- `lib/app`: inicialización, tema institucional (`#173B63`, `#19B7A5`, `#F2A541`, `#EAF1F7`) y guardia de sesión.
- `lib/features`: autenticación, inicio, señaléticas, escáner QR e inspecciones.
- `lib/data`: modelo `SenalVial` y repositorio `SenalRepository`.
- `test/`: pruebas unitarias y de widgets (`senal_vial_test.dart`).
- `specs/`: artefactos SDD (`00-context.md` a `09-task-plan.md`).
- `docs/`: evidencias reales (`docs/evidencias/`), guía de defensa (`docs/guia_defensa.md`) y fichas de hitos (`docs/fichas_hitos.md`).
- `KIT_PUBLICACION_APP/` y `assets/store_listing/`: material gráfico completo de Google Play (ícono 512 × 512, feature graphic 1024 × 500, 7 capturas reales, 4 piezas promocionales, textos ASO, maqueta académica y reflexión).

## Privacidad y declaración de uso de IA

El repositorio excluye `google-services.json`, `lib/firebase_options.dart`, keystores, `key.properties`, contraseñas y tokens. Se utilizaron herramientas de asistencia con IA (ChatGPT / Codex / Antigravity) para estructurar especificaciones SDD, código base, pruebas, análisis de errores y borradores del kit gráfico; todo el código, reglas, compilación y evidencias fueron revisados y probados por el estudiante.
