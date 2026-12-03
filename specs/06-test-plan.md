# Plan de pruebas

Ejecutar en teléfono o emulador. Estado inicial Pendiente. No completar resultado/evidencia sin observación real.

| ID | Escenario | Resultado esperado | Estado | Evidencia |
|---|---|---|---|---|
| TC-01 | Login válido | Sesión activa e inicio técnico. | Pendiente | — |
| TC-02 | Contraseña incorrecta | Error; no entra. | Pendiente | — |
| TC-03 | Abrir sin sesión | Login o bloqueo de vista privada. | Aprobado | Release instalado; muestra login sin sesión en Medium Phone API 37.0. |
| TC-04 | Consultar señaléticas | Documentos reales de Firestore. | Pendiente | — |
| TC-05 | QR registrado | Abre ficha correcta. | Pendiente | — |
| TC-06 | QR desconocido | Mensaje y opción para reintentar. | Pendiente | — |
| TC-07 | Denegar cámara | Mensaje y recuperación sin bloqueo. | Pendiente | — |
| TC-08 | Capturar foto | Imagen real en vista previa temporal; no se guarda en la nube. | Pendiente | — |
| TC-09 | Guardar inspección | Documento en Firestore y estado actualizado en la señalética. | Pendiente | — |
| TC-10 | Consultar historial | Inspecciones propias, recientes primero. | Pendiente | — |
| TC-11 | Fallo de red al guardar | Error real; no informa éxito. | Pendiente | — |
| TC-12 | Instalar APK release | Instala e inicia flujo principal. | Aprobado | Instalado e iniciado en Medium Phone API 37.0 (`emulator-5554`); muestra login. |
| TC-13 | Enviar campos vacíos | Bloquea y señala campos requeridos. | Aprobado | Login y registro: los mensajes aparecen bajo su campo tras corregir claves estables. |
| TC-14 | Pulsar guardar varias veces | Se crea una inspección. | Pendiente | — |
| TC-15 | Cerrar formulario con foto | La vista previa desaparece y no se crea archivo remoto. | Pendiente | — |
| TC-16 | Crear señalética con datos válidos | Se guarda en `senales_viales` con el UID del técnico y aparece en la lista. | Pendiente | — |
| TC-17 | Cerrar sesión | Firebase Authentication cierra la sesión y la app vuelve al login. | Pendiente | — |

Por ejecución, anotar fecha, versión/commit, dispositivo, pasos, resultado y nombre de evidencia en docs/evidencias. Si falla, registrar el defecto y repetir tras corregirlo.

Ejecución del 2026-12-03: se retiró la instalación debug del emulador (la firma no permitía actualizarla), se instaló el APK release firmado y se abrió en Medium Phone API 37.0 (`emulator-5554`). Sin iniciar sesión se muestra la pantalla de acceso (TC-03). Se probaron los formularios de login y registro con campos vacíos; la app bloquea el envío y muestra el mensaje de cada campo bajo el control correspondiente (TC-12 y TC-13 Aprobados). Los flujos que requieren sesión, cámara o datos de prueba siguen Pendientes.

## Guion para probar los flujos

Haz estas pruebas en el emulador o teléfono. Usa una cuenta de prueba y datos inventados; no captures correos, contraseñas ni datos personales. Para cada caso, compara lo que ocurrió con el resultado esperado de la tabla y registra **Aprobado** o **Fallido**. Si no alcanzaste a ejecutar un caso, déjalo **Pendiente**.

1. **Acceso:** inicia sesión con una cuenta válida (TC-01). Cierra la app y vuelve a abrirla sin cerrar sesión para comprobar el comportamiento de la sesión (TC-03). Cierra la sesión desde el botón de salida (TC-17). Vuelve a entrar con la contraseña equivocada y confirma que no avanza (TC-02).
2. **Señalética y Firestore:** inicia sesión, crea una señal con un código nuevo, por ejemplo `PRUEBA-001`, completa los campos y guarda (TC-16). En Firebase Console, abre la colección `senales_viales` y confirma que existe el documento y que `creadoPor` corresponde a la cuenta de prueba. Regresa a la app y confirma que aparece en la lista (TC-04); abre su ficha.
3. **QR:** desde el lector de la app, escanea un QR de la señal de prueba y confirma que abre la ficha correcta (TC-05). Escanea un código inexistente y confirma que muestra el mensaje de error y permite reintentar (TC-06). Si Android pregunta por la cámara, acepta para la prueba normal; para TC-07 deniega el permiso y confirma que la app muestra una explicación y deja recuperarse desde Ajustes.
4. **Inspección:** en la ficha, inicia una inspección, selecciona un estado, escribe una observación y una recomendación. Si tomas una foto, comprueba que solo se ve en la vista previa; no se conserva después de salir del formulario (TC-08 y TC-15). Guarda una sola vez, confirma el resultado y revisa en Firebase Console el documento de `inspecciones` y el estado actualizado de la señal (TC-09). Abre el historial y confirma que la inspección aparece (TC-10).
5. **Validaciones y fallos:** intenta guardar un formulario con campos obligatorios vacíos (TC-13), pulsa guardar dos veces seguidas con datos válidos solo en una prueba controlada (TC-14), y prueba un guardado sin conexión (TC-11), volviendo a activar la red después. No escribas “Aprobado” si no observaste el resultado esperado.
6. **Release:** cuando exista el APK release, instálalo aparte del modo debug y repite los pasos principales (TC-12). Registra la versión y el dispositivo en `docs/evidencias/release.md`.

Para cada prueba guarda una captura real si aporta evidencia, nómbrala con su ID (por ejemplo `TC-16-crear-senal.png`) y escribe el nombre de archivo en la columna Evidencia. No es necesario capturar pantallas de contraseñas o datos privados.
