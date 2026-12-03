# Guía para entender y defender la app

Esta guía explica el código que está en `lib/`. Úsala para estudiar y luego practica explicándolo sin leerla.

## Explicación breve de la app

“Señal Vial es una aplicación Flutter para técnicos. Firebase Authentication identifica al técnico. Firestore guarda las señaléticas y las inspecciones. El técnico puede crear una señal, buscarla por QR y registrar su estado, observaciones y recomendaciones. En el formulario puede tomar una foto para verla temporalmente, pero la imagen no se guarda. Las reglas de Firestore limitan el acceso a los datos del usuario autenticado.”

## Cómo empieza y decide qué pantalla mostrar

1. `lib/main.dart` es la entrada. `WidgetsFlutterBinding.ensureInitialized()` prepara Flutter para usar plugins antes de iniciar la app. `Firebase.initializeApp(...)` conecta Firebase con la configuración de Android. Después, `runApp` monta el widget raíz.
2. `lib/app/app.dart` define `SenalVialApp`, que crea el `MaterialApp` (tema, título y navegación inicial).
3. `_AuthGate` escucha `FirebaseAuth.instance.authStateChanges()` con `StreamBuilder`. Mientras Firebase responde muestra un indicador; si no hay sesión muestra `AuthPage`; si hay sesión muestra `HomePage`.
4. Cada pantalla visual se construye con un `Scaffold`: `appBar` es la barra superior y `body` es el contenido. El `FloatingActionButton` de inicio abre el formulario para crear una señal.

## Conceptos de Flutter que suelen preguntar

- **Widget:** pieza que describe una parte de la interfaz. En Flutter casi toda la interfaz, incluso texto y espacio, está compuesta por widgets.
- **`MaterialApp`:** raíz de una aplicación con componentes de Material, tema y pantalla inicial.
- **`Scaffold`:** estructura visual habitual de una pantalla: barra, cuerpo, botones flotantes, entre otros.
- **`AppBar`:** barra superior de una pantalla.
- **`body`:** contenido principal del `Scaffold`.
- **`child` y `children`:** `child` recibe un solo widget; `children` recibe una lista de widgets. `Column` organiza varios elementos verticalmente; `Row`, horizontalmente; `ListView` permite desplazarse por una lista. En esta app varios formularios usan `ListView` para que también quepan en pantallas pequeñas.
- **`StatelessWidget`:** sirve cuando la pantalla no guarda estado mutable propio. **`StatefulWidget`:** se usa cuando la interfaz cambia, por ejemplo al escribir, guardar o tomar una foto.
- **`setState`:** avisa a Flutter que cambió un valor local y que debe volver a dibujar ese estado. No guarda datos en Firebase.
- **`BuildContext`:** referencia a la posición de un widget en el árbol; se usa, por ejemplo, para navegar o consultar el tema.
- **`Navigator.push`:** abre otra pantalla. `Navigator.pop` la cierra y puede devolver un valor a la pantalla anterior.
- **`Future`:** representa una operación que termina una vez, como guardar un registro. **`Stream`:** entrega cambios durante el tiempo, como nuevas señales de Firestore.
- **`FutureBuilder` y `StreamBuilder`:** conectan respectivamente el resultado de un `Future` o los eventos de un `Stream` con la interfaz. Permiten mostrar carga, datos o error.
- **`dispose`:** libera controladores y recursos de una pantalla al cerrarse. **`mounted`:** se consulta antes de actualizar la interfaz después de una operación asíncrona, porque la pantalla podría haberse cerrado mientras esperaba.

## Recorrido por las carpetas y archivos

### `lib/app/`

- `app.dart`: widget raíz y puerta de autenticación. Si se quitara `_AuthGate`, la app dejaría de decidir la pantalla a partir de la sesión y se podría mostrar una pantalla sin comprobar el inicio de sesión.
- `app_theme.dart`: colores, estilos y aspecto compartido. Usa azul `#173B63`, turquesa `#19B7A5`, ámbar `#F2A541` y fondo `#EAF1F7`, los mismos de la identidad visual. Cambiarlo modifica la apariencia común, no la lógica de Firebase.

### `lib/features/auth/auth_page.dart`

Formulario de inicio de sesión y creación de cuenta. `Form` y `_formKey` coordinan validaciones; los `TextEditingController` leen los campos. `_submit` llama a Firebase Auth para iniciar sesión o crear usuario. `_saving` desactiva botones durante la petición y `_errorMessage` muestra errores entendibles. `dispose` libera los controladores.

Si se quitara la validación, podrían enviarse campos vacíos o mal escritos. Si se quitara la llamada a Firebase Auth, el formulario ya no autenticaría: solo mostraría campos.

### `lib/features/home/home_page.dart`

Pantalla de inicio después de autenticarse. Mantiene una instancia de `SenalRepository` y conecta las acciones para escanear QR, abrir el detalle, crear una señal y cerrar sesión. El botón de salida llama a `signOut`; `_AuthGate` detecta el cambio y vuelve al acceso.

### `lib/features/senaleticas/`

- `senal_list_page.dart`: escucha la lista con `StreamBuilder`. Presenta carga, error, estado vacío o tarjetas. Al tocar una tarjeta llama `onOpen`.
- `create_senal_page.dart`: formulario de descripción, tipo, ubicación y estado. Valida campos y solicita al repositorio que guarde. Los valores de tipo y estado deben coincidir con las opciones que aceptan las reglas de Firestore.
- `senal_detail_page.dart`: muestra la ficha, el estado actualizado, permite iniciar una inspección y muestra el historial guardado en Firestore.

### `lib/features/qr_scanner/qr_scanner_page.dart`

Usa `MobileScanner` y la cámara del teléfono. Al detectar un QR toma su texto (`rawValue`) y consulta al repositorio. Si encuentra una señal, cierra el escáner y devuelve el objeto a Inicio; si no, presenta un mensaje. `_handlingCode` evita procesar el mismo QR varias veces a la vez; `dispose` apaga el controlador y el temporizador.

Si se quitara la búsqueda en Firestore, la cámara podría leer el texto pero no abriría la ficha de la señal.

### `lib/features/inspecciones/inspection_form_page.dart`

Formulario de una inspección: estado, observación obligatoria, recomendación opcional y fotografía opcional. `ImagePicker` abre la cámara; `Image.file` muestra una vista previa temporal local. Al guardar, envía los datos de texto al repositorio. La foto no se sube y desaparece al cerrar el formulario.

Si no se da permiso de cámara o el dispositivo no tiene cámara disponible, no se podrá tomar la foto. El registro de texto puede guardarse sin foto porque esta es opcional.

### `lib/data/`

- `senal_vial.dart`: modelo de datos. Convierte un documento de Firestore en un objeto Dart y proporciona valores de respaldo para algunos campos ausentes. `id` es el identificador del documento; no es necesariamente un campo escrito dentro del documento.
- `senal_repository.dart`: concentra lecturas y escrituras de Firestore para que las pantallas no dupliquen esas operaciones. Filtra señales por `creadoPor`, busca una señal por el valor del QR, ordena el historial por fecha y registra la inspección. La transacción valida la señal y escribe la inspección y su nuevo estado como una operación coordinada.

Si se renombra un campo en Dart, también se debe actualizar el formulario, el modelo, el repositorio y las reglas de Firebase que usan ese campo.

### Archivos fuera de `lib/`

- `pubspec.yaml`: nombre del paquete y dependencias Flutter/Firebase/QR/cámara. Si se quita una dependencia que el código importa, la compilación deja de encontrar ese paquete.
- `assets/icon/icon.png`: fuente PNG del ícono Android. `flutter_launcher_icons` está en `dev_dependencies` y genera los tamaños de `android/app/src/main/res/`; el comando de la clase es `dart run flutter_launcher_icons`.
- `android/app/google-services.json` y `lib/firebase_options.dart`: configuración del proyecto Firebase. Son archivos locales e ignorados por Git para no publicar configuración del usuario.
- `firestore.rules`: reglas propuestas localmente. **No cambian Firebase hasta desplegarlas en el proyecto correcto**.
- `specs/`: requisitos, historias, diseño, modelo, pruebas, trazabilidad y release solicitados por la ficha.
- `docs/evidencias/`: lugar e instrucciones para guardar evidencias reales de pruebas.

## Dónde se guardan los datos

- `senales_viales/{id}`: código, tipo, descripción, ubicación, estado, usuario creador, QR, fecha y marca activa.
- `inspecciones/{id}`: id de señal, técnico, fecha, estado, observación y recomendación.

Authentication identifica quién está conectado. Firestore almacena señaléticas e inspecciones. La foto del formulario solo existe como vista previa temporal; no se guarda en la nube.

## Preguntas típicas y respuestas cortas

**¿Qué ocurre si quito `Firebase.initializeApp`?**  Firebase no queda inicializado y las llamadas de Authentication y Firestore fallan.

**¿Por qué `StreamBuilder` en la lista?**  Porque escucha una fuente que puede emitir cambios y actualiza la interfaz cuando Firestore cambia.

**¿Qué hace `setState` y guarda en Firestore?**  Solo actualiza la interfaz local. Para persistir se llama al repositorio y este usa el SDK de Firebase.

**¿Qué pasa si se cierra la sesión?**  Firebase Auth emite `null`; `_AuthGate` deja Inicio y muestra el acceso.

**¿Qué pasa si el usuario intenta leer una señal ajena?**  La consulta de la app filtra por UID y las reglas también exigen que `creadoPor` coincida con el UID autenticado. La seguridad no depende solo de ocultar botones.

**¿Qué hace la transacción al guardar una inspección?**  Comprueba que la señal existe y pertenece al técnico, crea la inspección y actualiza el estado de la señal de forma coordinada.

**¿Qué pasa con la foto al guardar?**  Solo sirve como vista previa del formulario. No se adjunta al documento ni se conserva al cerrar la pantalla.

**¿Qué pasa si quito `dispose` de un controlador?**  El recurso puede quedar sin liberar cuando se cierra la pantalla.

**¿El archivo `firestore.rules` ya se publicó?**  No: es la copia del proyecto. Se debe desplegar explícitamente en Firebase y verificar que se eligió el proyecto correcto.

## Estado que debes comprobar personalmente

La compilación todavía debe comprobarse después de los cambios Gradle y de retirar Storage. Ejecuta `flutter pub get` y `flutter run` en VS Code; luego prueba los flujos en el emulador o teléfono y registra solo resultados observados en `specs/06-test-plan.md` y `docs/evidencias/`.
