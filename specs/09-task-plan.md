# Plan de tareas para la entrega

Actualizado: 2 de diciembre de 2026.

## Cómo vamos a trabajar

Seguiremos las etapas en orden. Una etapa se marca como terminada solo cuando el resultado se haya comprobado. No se inventan pruebas, capturas, commits ni resultados. Firebase Storage queda fuera del alcance porque el profesor indicó que no se puede usar.

## Estado confirmado al organizar

- El proyecto ya tiene documentación en `specs/00` a `specs/08`, pero esta matriz todavía está pendiente de completar con resultados reales.
- El plugin Kotlin se actualizó a `2.4.21` y `android/app/build.gradle.kts` usa `compilerOptions` con JVM 11. La compilación todavía no está confirmada.
- Firebase Storage se retiró del código, las dependencias, la configuración local y las reglas nuevas de Firestore. La foto queda como vista previa temporal. El bucket remoto de Firebase no se ha borrado ni modificado.
- Hay un repositorio Git local, pero `main` aún no tiene commits y no hay remoto de GitHub configurado.
- El ícono 512 × 512 y la imagen destacada 1024 × 500 existen. No hay seis capturas reales guardadas.
- El plan de pruebas contiene casos pendientes. No se encontró APK release ni AAB firmado; los APK debug no sustituyen esos entregables.
- La ficha comercial ya tiene nombre, tagline, descripciones, público objetivo, propuesta de valor y categoría sugerida; falta revisar el resultado con el profesor.
- La captura de Firebase entregada por el estudiante muestra el proyecto `senal-vial`, Firestore y documentos en `senales_viales`. `.firebaserc` y la configuración Android local también apuntan a `senal-vial`. La captura es de la pestaña Datos y no confirma por sí sola qué versión de reglas está publicada.
- El estudiante ya informó que publicó reglas de Firestore. Queda comprobar que las reglas vigentes en Firebase coincidan con el archivo `firestore.rules` de esta entrega.

## Etapas

### 0. Confirmar que la app vuelve a compilar

**Estado: Compilación release confirmada; pendiente instalar y abrir el APK en un emulador de prueba.**

- En VS Code, con el emulador Android iniciado, ejecutar desde la carpeta del proyecto:

  ```powershell
  flutter clean
  flutter pub get
  flutter run
  ```

- Si aparece un error, guardar las líneas desde `What went wrong` hasta el final y corregir esa causa antes de avanzar.
- Flutter estaba usando `C:\` como home, por lo que se ejecutó el SDK directamente con las rutas correctas para Gradle. La compilación release se completó y se verificaron las firmas.

**Se completa cuando:** la app abre en el emulador y no aparece `BUILD FAILED`.

### 1. Ajustar el alcance para no usar Firebase Storage

**Estado: Implementación local hecha; verificación pendiente.**

- Se quitó la dependencia y las llamadas a Firebase Storage del código.
- La foto es solo una vista previa temporal; no se afirma que se suba o conserve en la nube.
- README, especificaciones, reglas de Firestore y material comercial describen Authentication y Firestore, sin persistencia remota de fotos.
- El bucket de Firebase Console no se eliminó ni se cambió.

**Se completa cuando:** la nueva versión compile y el formulario de inspección funcione según este alcance.

### 2. Poner al día README y SDD

**Estado: Hecho; revisar después de probar la app.**

- Se alinearon README, requisitos, historias, arquitectura, modelo de datos, pruebas, trazabilidad y guía de defensa con la exclusión de Storage.
- Las pruebas y evidencias continúan pendientes y se completarán con resultados reales.
- Este documento mantiene las tareas y su orden.

**Se completa cuando:** los documentos no prometen funciones que la app no tiene.

### 3. Probar la app y completar la matriz

**Estado: Pendiente.**

- Probar inicio/cierre de sesión, errores de autenticación, lista y registro en Firestore, validaciones, QR y los demás flujos que sigan en el alcance.
- Anotar fecha, versión, dispositivo, resultado y archivo de evidencia en `specs/06-test-plan.md`.
- Registrar como fallidos los casos que no pasen y repetirlos después de corregirlos.

**Se completa cuando:** cada caso aplicable tiene resultado y evidencia real, sin casos marcados como aprobados por suposición.

### 4. Preparar material gráfico y ficha comercial

**Estado: Parcial.**

- Conservar el ícono 512 × 512 y la imagen destacada 1024 × 500; revisar que representen las pantallas y funciones finales.
- Nombre, tagline, descripciones, público objetivo, propuesta de valor y categoría sugerida están redactados en el kit; confirmar el texto con el profesor.
- Después de probar la app, tomar y guardar al menos seis capturas reales; se propusieron siete pantallas distintas. Usar datos de prueba y ocultar información personal.

**Se completa cuando:** están los dos recursos gráficos, la ficha completa y seis capturas auténticas dentro del kit/carpeta de evidencias.

### 5. Publicar el código y la documentación en GitHub

**Estado: Pendiente; visibilidad pública confirmada por el estudiante. El complemento de GitHub aparece instalado, pero todavía no hay remoto ni commits y sus funciones de publicación no están disponibles en esta sesión.**

- Revisar `.gitignore` y comprobar que no se incluyan keystore, `key.properties`, contraseñas, tokens ni archivos de cuenta de servicio.
- Crear/conectar el repositorio de GitHub, hacer commits reales y subir código, README, SDD, material autorizado y evidencias no sensibles.
- Completar la trazabilidad con hashes reales de los commits.

**Se completa cuando:** el enlace del repositorio abre y contiene el código y documentos requeridos.

### 6. Generar y verificar APK release y AAB firmado

**Estado: Parcial: APK release y AAB generados y firmas verificadas; instalación y prueba del APK pendientes.**

- Guardar una copia segura del keystore y `key.properties`. No subir ni compartir ninguno de esos archivos.
- APK release generado y verificado con `apksigner`; AAB generado y verificado con `jarsigner`.
- Instalar el APK release en Android y comprobar que abre y ejecuta los flujos principales.
- Guardar evidencia de generación, instalación y verificación del AAB.

**Se completa cuando:** el APK release está instalado y comprobado, y el AAB firmado tiene evidencia de verificación.

### 7. Crear GitHub Release y preparar la defensa

**Estado: Pendiente.**

- Crear una GitHub Release asociada a una versión/tag real y adjuntar el APK release.
- Organizar una demostración breve: problema, recorrido de pantallas, Firebase Authentication, lectura/escritura de Firestore y decisiones técnicas.
- Practicar explicar el código y responder preguntas individualmente.

**Se completa cuando:** la Release puede descargarse y el estudiante puede explicar y demostrar el flujo sin depender de una presentación ajena.

## Siguiente paso

La etapa 1 y la actualización inicial de documentos están hechas. Completar ahora la etapa 0; después probaremos los flujos antes de capturar pantallas o generar versiones finales.
