# Plan de tareas para la entrega

Actualizado: 3 de diciembre de 2026.

## Etapas

### 0. Confirmar compilación y arranque
**Estado: Completado.**
- `flutter analyze` sin incidencias y `flutter test` con 6/6 pruebas aprobadas.
- APK release y AAB firmado compilados y verificados; APK instalado y ejecutado en `Medium Phone API 37.0`.

### 1. Ajustar alcance sin Firebase Storage
**Estado: Completado.**
- Storage retirado de dependencias, código, reglas, SDD y material gráfico de Google Play.
- La fotografía funciona únicamente como vista previa temporal en `InspectionFormPage`.

### 2. Desplegar reglas Firestore y alinear SDD
**Estado: Completado.**
- `firestore.rules` desplegadas correctamente en el proyecto Firebase `senal-vial`.
- `README.md`, `specs/00`–`09` y `docs/fichas_hitos.md` actualizados con trazabilidad real.

### 3. Probar la app y completar la matriz
**Estado: Completado en emulador (14/17 aprobados); 3 casos físicos pendientes (`TC-05`, `TC-06`, `TC-14`).**
- Flujos de autenticación, errores de credenciales, creación/lectura en Firestore, permisos de cámara, vista previa temporal, transacción de inspección, historial, error sin conexión y cierre de sesión verificados en vivo con capturas en `docs/evidencias/`.

### 4. Preparar material gráfico y ficha comercial
**Estado: Completado.**
- `KIT_PUBLICACION_APP/` completo: identidad visual, ícono `512 × 512`, 7 capturas reales (`1080 × 2400`, PNG RGB), 4 piezas promocionales `1080 × 1920` con capturas reales integradas, imagen destacada `1024 × 500`, textos ASO con conteo y privacidad, maqueta académica actualizada y registro de prompts y reflexión.
- Copia espejo en `assets/store_listing/` y paquete comprimido `KIT_PUBLICACION_APP.zip`.

### 5. Publicar código y documentación en GitHub
**Estado: En progreso.**
- Repositorio público `https://github.com/maxichavezdiaz/senal-vial-app` configurado en `origin` con commits `b424e00` y `7d02c6e`.
- Pendiente hacer `git push` de los nuevos commits y subir el GitHub Release con `app-release.apk` adjunto.

### 6. Generar y verificar APK release y AAB firmado
**Estado: Completado.**
- `app-release.apk` (66.106.706 bytes, `apksigner` válido) y `app-release.aab` (54.009.772 bytes, `jarsigner` válido) generados y documentados en `docs/evidencias/release.md`.

### 7. Crear GitHub Release y preparar la defensa
**Estado: Parcial (guía y fichas listas; pendiente publicar Release en web y defensa oral).**
- Guía de estudio y defensa en `docs/guia_defensa.md` y fichas de hitos en `docs/fichas_hitos.md`.
