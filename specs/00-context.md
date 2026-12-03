# Contexto del proyecto

## Problema y objetivo

La empresa requiere centralizar la consulta de señaléticas e inspecciones de terreno. La app Android permite que un técnico autenticado consulte activos, los identifique con QR y registre su estado y observaciones. Firebase conserva los datos.

## Usuarios

- Técnico: inicia/cierra sesión; consulta, crea e identifica señaléticas; registra inspecciones y consulta su historial.
- Docente: evalúa la demostración, datos, seguridad, trazabilidad y evidencias.

## Alcance

- Firebase Authentication con correo y contraseña.
- Consulta, creación y ficha de señaléticas propias en Cloud Firestore.
- Escaneo QR con cámara y resolución de una señal existente.
- Inspección con fecha/hora, UID/correo del técnico, estado controlado, observación y recomendación.
- Captura y vista previa temporal de una fotografía opcional en el formulario de inspección. La imagen no se guarda.
- Historial reciente, validaciones y estados de carga/error/vacío.

## Exclusiones

- Modo offline/sincronización.
- Generación, impresión o descarga QR desde la app.
- Roles administrativos, panel web y gestión de usuarios.
- Publicación pagada en Play Store.
- GPS, salvo que se agregue como mejora justificada.

## Restricciones y supuestos

- Android es el objetivo de evaluación.
- Se reutiliza Firebase senal-vial y la colección senales_viales de la primera actividad.
- Las inspecciones se guardan en la colección inspecciones de Firestore.
- El QR contiene el ID del documento; para documentos antiguos se acepta codigoQR o codigo.
- Firebase Storage queda fuera del alcance por indicación del profesor.
- QR/cámara requieren teléfono o emulador con cámara real.
- Evidencias deben provenir de la app ejecutándose.

## Uso de IA

Codex apoya el esqueleto, implementación inicial y documentación. El estudiante revisa, modifica y declara el uso de IA, y debe explicar el código.
