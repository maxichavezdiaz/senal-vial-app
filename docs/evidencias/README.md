# Evidencias reales

Capturas obtenidas directamente desde el APK release (`0.1.0+1`) ejecutado en `Medium Phone API 37.0` (`emulator-5554`), usando únicamente cuentas y datos de prueba sin información personal sensible.

## Archivos de evidencia

- `TC-02-login-error.png`: Error de credenciales inválidas al iniciar sesión.
- `TC-04-listado-firestore.png`: Listado en tiempo real desde `senales_viales` en Cloud Firestore.
- `TC-07-permiso-camara-denegado.png`: Mensaje informativo al rechazar permiso de cámara sin bloquear el formulario.
- `TC-08-vista-previa-foto.png`: Captura con cámara y vista previa temporal en el formulario de inspección.
- `TC-09-10-inspeccion-historial.png`: Guardado de inspección en Firestore, actualización de estado e historial visible.
- `TC-11-error-sin-red.png`: Error real al intentar guardar una inspección sin conexión (`UNAVAILABLE`).
- `TC-13-release-validacion.png`: Validación de campos vacíos en el formulario de registro.
- `TC-15-sin-foto-retenida.png`: Reapertura del formulario confirmando que la foto no persiste ni se sube.
- `TC-16-crear-senal.png`: Creación de señalética válida en Firestore.
- `TC-17-cerrar-sesion.png`: Cierre de sesión y retorno automático a `AuthPage`.
- `QR-visor-camara.png`: Visor de cámara del escáner QR activo.
- `release.md`: Registro de compilación, tamaños, hashes SHA-256 y verificación de firma del APK y AAB.

Relaciona cada captura con su caso de prueba en `specs/06-test-plan.md`.
