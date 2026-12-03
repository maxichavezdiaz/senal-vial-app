# Plan de pruebas

Ejecutado sobre el APK release (`0.1.0+1`) instalado en `Medium Phone API 37.0` (`emulator-5554`), con `firestore.rules` desplegadas en el proyecto Firebase `senal-vial`, además de pruebas unitarias/widget en `test/senal_vial_test.dart`.

| ID | Escenario | Resultado esperado | Estado | Evidencia |
|---|---|---|---|---|
| TC-01 | Login válido / registro técnico | Sesión activa e inicio técnico. | Aprobado | Cuenta de prueba creada/autenticada en Firebase Auth; abrió listado (`TC-04-listado-firestore.png`). |
| TC-02 | Contraseña incorrecta | Error; no entra. | Aprobado | Mostró `Correo o contraseña incorrectos.` (`TC-02-login-error.png`). |
| TC-03 | Abrir sin sesión | Login o bloqueo de vista privada. | Aprobado | Release instalado muestra pantalla de login sin sesión en Medium Phone API 37.0. |
| TC-04 | Consultar señaléticas | Documentos reales de Firestore. | Aprobado | Listado en tiempo real desde `senales_viales` con 3 señales (`TC-04-listado-firestore.png`). |
| TC-05 | QR registrado | Abre ficha correcta. | Pendiente | Visor de cámara QR operativo (`QR-visor-camara.png`); pendiente lectura de un QR impreso/físico. |
| TC-06 | QR desconocido | Mensaje y opción para reintentar. | Pendiente | Visor de cámara QR operativo (`QR-visor-camara.png`); pendiente lectura de un QR desconocido físico. |
| TC-07 | Denegar cámara | Mensaje y recuperación sin bloqueo. | Aprobado | Al rechazar permiso mostró `No se pudo abrir la cámara. Revisa el permiso de cámara en Ajustes.` (`TC-07-permiso-camara-denegado.png`). |
| TC-08 | Capturar foto | Imagen real en vista previa temporal; no se guarda en la nube. | Aprobado | Permiso concedido; cámara del emulador capturó imagen y mostró vista previa temporal (`TC-08-vista-previa-foto.png`). |
| TC-09 | Guardar inspección | Documento en Firestore y estado actualizado en la señalética. | Aprobado | Transacción creó documento en `inspecciones` y actualizó estado de `Regular` a `Bueno` (`TC-09-10-inspeccion-historial.png`). |
| TC-10 | Consultar historial | Inspecciones propias, recientes primero. | Aprobado | Ficha muestra historial guardado con fecha, estado, observación y recomendación (`TC-09-10-inspeccion-historial.png`). |
| TC-11 | Fallo de red al guardar | Error real; no informa éxito. | Aprobado | Con Wi-Fi y datos desactivados, falló con `UNAVAILABLE: Unable to resolve host firestore.googleapis.com` (`TC-11-error-sin-red.png`). |
| TC-12 | Instalar APK release | Instala e inicia flujo principal. | Aprobado | Instalado e iniciado en `Medium Phone API 37.0` (`emulator-5554`). |
| TC-13 | Enviar campos vacíos | Bloquea y señala campos requeridos. | Aprobado | Login y registro validan campos requeridos (`TC-13-release-validacion.png` y `test/senal_vial_test.dart`). |
| TC-14 | Pulsar guardar varias veces | Se crea una inspección. | Pendiente | En código `_saving` deshabilita el botón al guardar; pendiente observación en vivo de doble pulsación rápida. |
| TC-15 | Cerrar formulario con foto | La vista previa desaparece y no se crea archivo remoto. | Aprobado | Al reabrir `Nueva inspección` después de guardar no queda foto retenida (`TC-15-sin-foto-retenida.png`). |
| TC-16 | Crear señalética con datos válidos | Se guarda en `senales_viales` con el UID del técnico y aparece en la lista. | Aprobado | Tres señaléticas guardadas tras desplegar `firestore.rules` vigentes (`TC-16-crear-senal.png`, `TC-04-listado-firestore.png`). |
| TC-17 | Cerrar sesión | Firebase Authentication cierra la sesión y la app vuelve al login. | Aprobado | Al pulsar cerrar sesión retornó a `AuthPage` (`TC-17-cerrar-sesion.png`). |

## Registro de ejecuciones observadas

- **2026-12-03 (sesión 1)**: se retiró la instalación debug del emulador, se instaló el APK release firmado en `Medium Phone API 37.0` (`emulator-5554`) y se verificaron TC-03, TC-12 y TC-13 (`TC-13-release-validacion.png`).
- **2026-12-03 (sesión 2)**: al probar creación de señalética se detectó `PERMISSION_DENIED` porque las reglas publicadas en Firebase correspondían a la versión previa; se desplegó `firestore.rules` mediante `firebase deploy --only firestore:rules --project senal-vial` y a continuación se probaron exitosamente TC-01, TC-02, TC-04, TC-07, TC-08, TC-09, TC-10, TC-11, TC-15, TC-16 y TC-17 con evidencias en `docs/evidencias/`, además de `flutter analyze` (sin incidencias) y `flutter test` (6/6 pruebas aprobadas).

## Guion para pruebas pendientes en dispositivo físico (TC-05, TC-06, TC-14)

1. Abrir el escáner QR (`Escanear QR`) frente a un código QR impreso con el ID de una señalética registrada (por ejemplo `fmrRVkueuGaXLMxK7Xch`) para verificar apertura directa de ficha (`TC-05`).
2. Escanear un QR con texto inexistente para confirmar el mensaje de error y reintento (`TC-06`).
3. En una inspección válida, pulsar rápidamente dos veces `Guardar inspección` y confirmar en Firestore que solo se registra un documento (`TC-14`).
