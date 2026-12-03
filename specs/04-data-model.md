# Modelo de datos y reglas

## Colección senales_viales

Se conserva la colección existente.

| Campo | Tipo | Obligatorio nuevo | Uso |
|---|---|---:|---|
| codigo | string | Sí | Código visible generado. |
| codigoQR | string | Sí | ID de documento; se resuelve al escanear. |
| tipo | string | Sí | Preventiva, Reglamentaria o Informativa. |
| descripcion | string | Sí | Descripción del activo. |
| ubicacion | string | Sí | Ubicación en texto. |
| estadoConservacion | string | Sí | Bueno, Regular o Malo. |
| creadoPor | string | Sí | UID creador. |
| fechaCreacion | timestamp | Sí | Fecha del servidor. |
| activa | boolean | Sí | Vigencia. |
| actualizadoEn | timestamp | No | Último cambio de estado. |

Documentos antiguos pueden no tener codigoQR ni activa. Para resolver QR se admite el ID o los campos codigoQR/codigo.

## Colección inspecciones

| Campo | Tipo | Requerido | Uso |
|---|---|---:|---|
| senaleticaId | string | Sí | ID en senales_viales. |
| tecnicoUid | string | Sí | UID de Authentication. |
| tecnicoEmail | string | Sí | Correo del técnico. |
| fechaHora | timestamp | Sí | Fecha del servidor. |
| estadoConservacion | string | Sí | Bueno, Regular o Malo. |
| observacion | string | Sí | Resultado técnico no vacío. |
| recomendacion | string | Sí | Recomendación, admite vacío. |

La foto opcional del formulario solo se previsualiza localmente y no forma parte del documento de Firestore.

## Consultas e índices

La lista filtra por creadoPor. El historial filtra por senaleticaId y tecnicoUid y ordena en memoria por fecha. Si Firebase solicita índice, guardar definición en firestore.indexes.json.

## Seguridad

firestore.rules permite lectura propia, creación validada y actualización limitada de estado. Las inspecciones son del técnico autenticado y apuntan a señalética propia. Todo lo demás se deniega. Publicar estas reglas en Firebase es un paso separado.
