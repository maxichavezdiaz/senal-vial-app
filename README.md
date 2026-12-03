# Señal Vial

Aplicación Flutter para técnicos que registra y consulta señaléticas viales e inspecciones. Firebase Authentication gestiona las cuentas y Cloud Firestore almacena señaléticas e inspecciones.

## Funciones

- Crear una cuenta e iniciar/cerrar sesión con Firebase Authentication.
- Consultar, registrar e identificar señaléticas por QR.
- Registrar el estado de conservación, observación y recomendación de una inspección.
- Tomar una foto y verla como vista previa temporal en el formulario. La fotografía no se guarda al registrar la inspección.
- Consultar el historial de inspecciones.

La aplicación usa Firebase Authentication y Cloud Firestore. **No usa Firebase Storage.** Las reglas de acceso de Firestore están en `firestore.rules`; hay que publicarlas en el proyecto Firebase correcto antes de probar las escrituras.

## Requisitos

- Flutter y Dart compatibles con `pubspec.yaml`.
- Android Studio o Android SDK, un emulador o teléfono Android.
- Visual Studio Code con las extensiones Flutter y Dart.
- Acceso al proyecto Firebase `senal-vial`.
- Firebase CLI y FlutterFire CLI si necesitas regenerar reglas o configuración.

## Configurar Firebase

1. En Firebase Authentication, habilita el proveedor Email/Password.
2. Comprueba que Cloud Firestore esté creado.
3. Si debes regenerar la configuración Android, ejecuta `flutterfire configure --project=senal-vial --platforms=android` y selecciona la app cuyo identificador Android es `cl.ceduc.senal_vial`.
4. Conserva `lib/firebase_options.dart` y `android/app/google-services.json` en tu copia local. No subas contraseñas, cuentas de servicio ni claves privadas.
5. Para publicar las reglas de Firestore, inicia sesión con Firebase CLI, revisa el proyecto seleccionado y ejecuta `firebase deploy --only firestore:rules`.

La colección `senales_viales` conserva las señales de la actividad anterior. La colección `inspecciones` guarda estado, observación, recomendación, fecha y técnico. La vista previa de una fotografía se pierde al cerrar el formulario.

## Ejecutar

Desde esta carpeta, en una terminal:

```powershell
flutter pub get
flutter run
```

El punto de entrada está en `lib/main.dart`. Selecciona un emulador Android o conecta un teléfono con depuración USB.

## APK release y AAB firmado

El keystore y `android/key.properties` son locales, están ignorados por Git y no deben subirse al repositorio público. La clave release ya fue creada en esta computadora. Haz una copia de seguridad segura antes de depender de ella para futuras actualizaciones.

Con Firebase configurado localmente, genera los artefactos desde la raíz:

```powershell
flutter build apk --release
flutter build appbundle --release
```

Después verifica la firma del APK con `apksigner`, la firma del AAB con `jarsigner` e instala el APK release. Registra los resultados reales en `docs/evidencias/release.md`. Consulta `specs/08-release.md` para los pasos y rutas de salida.

## Tecnologías y carpetas

- Flutter/Dart: interfaz y lógica móvil.
- `firebase_core`, `firebase_auth`: inicialización y autenticación.
- `cloud_firestore`: lectura y escritura de los datos.
- `mobile_scanner`: lectura de códigos QR.
- `image_picker`: captura de foto y vista previa local temporal.
- `lib/app`: inicio, tema y protección de sesión.
- `lib/features`: autenticación, señaléticas, QR e inspecciones.
- `lib/data`: modelo y operaciones de Firestore.
- `specs`: contexto, requisitos, arquitectura, modelo, pruebas, trazabilidad, release y plan de tareas.
- `docs/evidencias`: instrucciones para registrar las pruebas reales.

## Material gráfico y publicación

El kit académico está en `KIT_PUBLICACION_APP/`. Incluye un ícono 512 × 512, una imagen destacada 1024 × 500, textos preliminares y plantillas. Las plantillas no son evidencia: reemplázalas por capturas reales de la aplicación. El APK y AAB release ya se generaron; antes de presentar la versión final todavía hay que instalar el APK y probar los flujos.

## Pruebas y defensa

Completa `specs/06-test-plan.md` solo con resultados observados. Guarda las capturas en `docs/evidencias/` y relaciónalas con su caso de prueba. Revisa `docs/guia_defensa.md`; el estudiante debe poder explicar y demostrar el código individualmente.

## Privacidad y uso de IA

El repositorio no debe contener `google-services.json`, `lib/firebase_options.dart`, keystores, `key.properties`, contraseñas, tokens ni cuentas de servicio. Codex apoyó la creación de la base, implementación y documentación; revisa cada archivo y declara el uso de IA según la pauta.
