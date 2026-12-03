# Fichas de evidencias por hito y declaración de autoría

Completa los campos personales (`Nombre del estudiante`, `Firma` y enlace final del GitHub Release tras subir `app-release.apk`) antes de entregar en Moodle.

---

## FICHA HITO 1 – ESPECIFICACIÓN (DÍAS 1–3)

- **Nombre del estudiante:** Maximiliano Chávez Díaz *(confirmar nombre completo)*
- **URL del repositorio:** `https://github.com/maxichavezdiaz/senal-vial-app`
- **Versión/commit evaluado:** `b424e00` (`Entrega inicial de Señal Vial y documentación`)
- **Problema, usuario y objetivo de la solución:** Centralizar el catastro e inspección de señaléticas viales en terreno para técnicos autenticados, evitando registros dispersos en formularios manuales.
- **RF seleccionados y justificación:** RF-28 (Auth), RF-29 (Consultar), RF-30 (Crear), RF-31 (Vista previa foto), RF-33/43 (QR), RF-34/35/37 (Inspección, conservación, observaciones), RF-45 (Historial). RF-32 (Storage) quedó excluido por instrucción docente; RF-38/39/40/41/42/46 excluidos según pauta.
- **Historias de usuario y criterios de aceptación incluidos:** HU-01 a HU-07 en `specs/02-user-stories.md` y criterios verificables en `specs/01-requirements.md`.
- **Archivos SDD entregados (`/specs`):** `00-context.md` a `09-task-plan.md`.
- **Arquitectura y modelo de datos:** Capas por feature (`lib/app`, `lib/data`, `lib/features`) + Cloud Firestore (`senales_viales`, `inspecciones`) en `specs/03-architecture.md` y `specs/04-data-model.md`.
- **Enlace/captura de wireframes:** Flujo y estados en `specs/05-ui-spec.md`.
- **Riesgos, supuestos y exclusiones:** Documentados en `specs/00-context.md` (sin modo offline ni Firebase Storage).
- **Evidencia adjunta:** Commits del repositorio, carpeta `specs/` y `specs/07-traceability.md`.

---

## FICHA HITO 2 – FIREBASE Y AUTENTICACIÓN (DÍAS 4–6)

- **URL del repositorio y commit:** `https://github.com/maxichavezdiaz/senal-vial-app` · `b424e00` / `7d02c6e`
- **Proyecto Firebase configurado:** Sí (`senal-vial`).
- **Proveedor de autenticación utilizado:** Firebase Authentication (Email/Password).
- **Prueba de login exitoso:** Aprobado (TC-01; cuenta técnica autenticada abre `HomePage`).
- **Prueba de credenciales inválidas:** Aprobado (TC-02; muestra `Correo o contraseña incorrectos.`, evidencia `docs/evidencias/TC-02-login-error.png`).
- **Prueba de acceso sin sesión:** Aprobado (TC-03; `_AuthGate` redirige a `AuthPage`).
- **Consulta de señaléticas desde Firestore:** Aprobado (TC-04; listado filtrado por `creadoPor`, evidencia `docs/evidencias/TC-04-listado-firestore.png`).
- **Reglas de seguridad revisadas:** Sí; `firestore.rules` desplegadas en `senal-vial` mediante `firebase deploy --only firestore:rules --project senal-vial`.
- **Incidencias y correcciones realizadas:** Se actualizaron claves estables en `auth_page.dart` (`7d02c6e`) y se desplegaron las reglas actuales de `firestore.rules` tras detectar `PERMISSION_DENIED` con las reglas de la evaluación anterior.

---

## FICHA HITO 3 – QR, CÁMARA E INSPECCIÓN (DÍAS 7–10)

- **URL del repositorio y commit:** `https://github.com/maxichavezdiaz/senal-vial-app`
- **Dispositivo/emulador utilizado:** Medium Phone API 37.0 (`emulator-5554`).
- **QR válido / inválido probado:** Visor `MobileScanner` operativo con cámara activa (`docs/evidencias/QR-visor-camara.png`). Lectura física de QR válido/desconocido (`TC-05`, `TC-06`) pendiente de prueba en dispositivo con QR impreso.
- **Captura con cámara real:** Aprobado (TC-08; vista previa temporal en `docs/evidencias/TC-08-vista-previa-foto.png`).
- **Fotografía en Firebase Storage:** Excluida del alcance por indicación docente (`RF-32`); foto se mantiene solo como vista previa temporal (`TC-15-sin-foto-retenida.png`).
- **Inspección creada en Firestore:** Aprobado (TC-09; transacción escribe en `inspecciones` y actualiza `estadoConservacion` en `senales_viales`).
- **Relación inspección-señalética-técnico verificada:** Sí (`senaleticaId`, `tecnicoUid`, `tecnicoEmail` validados en código y `firestore.rules`).
- **Observaciones/estado guardados correctamente:** Aprobado (`docs/evidencias/TC-09-10-inspeccion-historial.png`).
- **Defectos conocidos y plan de corrección:** Ningún defecto bloqueante en el flujo probado; ejecutar `TC-05`, `TC-06` y `TC-14` en teléfono físico durante la demostración.

---

## FICHA HITO 4 – PRUEBAS Y MATERIAL PLAY (DÍA 11)

- **URL del repositorio y commit:** `https://github.com/maxichavezdiaz/senal-vial-app`
- **Casos de prueba ejecutados / aprobados:** 14 aprobados de 17 en emulador (`specs/06-test-plan.md`) + 6/6 pruebas automatizadas (`test/senal_vial_test.dart`).
- **Pruebas de permisos, errores y conectividad:** Permiso de cámara denegado (`TC-07`), fallo de red sin conexión (`TC-11`), campos vacíos (`TC-13`), todos aprobados con captura.
- **Historial por señalética demostrado:** Sí (`TC-10`, `docs/evidencias/TC-09-10-inspeccion-historial.png`).
- **Ícono 512×512:** `KIT_PUBLICACION_APP/02_icono/icon_512x512.png` (y copia en `assets/store_listing/`).
- **Feature graphic 1024×500:** `KIT_PUBLICACION_APP/05_imagen_destacada/feature_graphic_1024x500.png`.
- **Capturas reales:** 7 capturas reales en `KIT_PUBLICACION_APP/03_capturas_reales/` + 4 composiciones promocionales `1080 × 1920` en `KIT_PUBLICACION_APP/04_imagenes_promocionales/`.
- **Descripción breve, completa y privacidad:** En `KIT_PUBLICACION_APP/06_textos_play_store/ficha_play_store.md` (10/30, 73/80, 777/4000 caracteres).
- **Mejoras realizadas tras pruebas:** Se eliminó la frase “evidencia fotográfica” del banner y “fotos asociadas” de la pieza 4 para mantener coherencia estricta con la app sin Storage.

---

## FICHA HITO 5 – RELEASE Y DEFENSA (DÍA 12)

- **URL del repositorio:** `https://github.com/maxichavezdiaz/senal-vial-app`
- **Tag y GitHub Release:** Tag `v1.0.0` (`https://github.com/maxichavezdiaz/senal-vial-app/releases/tag/v1.0.0`).
- **URL directa del APK en Release:** `https://github.com/maxichavezdiaz/senal-vial-app/releases/download/v1.0.0/app-release.apk`
- **Ruta/nombre del AAB firmado entregado:** `build/app/outputs/bundle/release/app-release.aab` (54.009.772 bytes).
- **Comando de compilación APK y resultado:** `flutter build apk --release` -> Exitoso (`66.106.706` bytes; SHA-256 `D4979E167EC279534C7D20D5313EE2FF1A732595D07505BEF861BFA413045934`).
- **Comando de compilación AAB y resultado:** `flutter build appbundle --release` -> Exitoso (`54.009.772` bytes; SHA-256 `91648A7633061032D7806E6AD05EC69A9874D6ADE596BD4445505709CF62BA19`).
- **Verificación de firma:** `apksigner verify` válido (v2, 1 firmante) y `jarsigner -verify` (`jar verified`) registrados en `docs/evidencias/release.md` sin exponer secretos.
- **README y guía de ejecución actualizados:** Sí (`README.md`, `specs/08-release.md`, `docs/guia_defensa.md`).
- **Demostración funcional realizada:** Verificada en `emulator-5554`; pendiente defensa oral ante el docente.

---

## DECLARACIÓN DE AUTORÍA Y USO DE HERRAMIENTAS

| Declaración | Registro |
|---|---|
| Nombre del estudiante | ____________________________________________ |
| Herramientas de IA utilizadas | ChatGPT, Codex y Antigravity (apoyo en estructura SDD, código base, pruebas, depuración y material gráfico, revisado y validado en emulador). |
| Recursos externos y licencias | Flutter SDK (BSD-3), paquetes pub.dev (`firebase_core`, `firebase_auth`, `cloud_firestore`, `mobile_scanner`, `image_picker`, `flutter_launcher_icons`), Material Icons. |
| Firma | ____________________________________________ |
| Fecha | 03-12-2026 |
