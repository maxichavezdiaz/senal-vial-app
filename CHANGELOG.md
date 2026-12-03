# Cambios

## 0.1.0

- Creación de la base Flutter Android (`cl.ceduc.senal_vial`) con tema institucional y guardia de autenticación.
- Especificaciones SDD completas (`specs/00-context.md` a `specs/09-task-plan.md`).
- Integración con Firebase Authentication y Cloud Firestore (`senales_viales` e `inspecciones`) con reglas desplegadas en `senal-vial`.
- Escáner QR (`mobile_scanner`) y captura opcional de fotografía para vista previa temporal (`image_picker`).
- Pruebas unitarias y de widgets en `test/senal_vial_test.dart` y pruebas funcionales sobre APK release en emulador Android con evidencias reales en `docs/evidencias/`.
- Compilación y verificación de `app-release.apk` y `app-release.aab` firmados.
- Kit gráfico completo de Google Play en `KIT_PUBLICACION_APP/` y `assets/store_listing/` con capturas reales.
