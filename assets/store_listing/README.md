# Kit gráfico y textual para Google Play

La entrega ordenada está en `KIT_PUBLICACION_APP/`. Este directorio conserva el acceso desde `assets/` a esa carpeta. El kit todavía necesita capturas auténticas tomadas de la app ejecutándose; los PNG que dicen `plantilla` y la maqueta no son materiales finales ni evidencia de funcionamiento.

## Identidad aplicada al proyecto

- Azul técnico `#173B63`, turquesa `#19B7A5`, ámbar `#F2A541`, gris claro `#EAF1F7` y blanco `#FFFFFF`.
- Títulos: Poppins SemiBold. Texto: Inter Regular. Ambas son sugerencias para edición en Canva.
- Ícono de aplicación: rombo de señal vial con alerta, sin texto.

El ícono 512 × 512 se conecta al lanzador Android mediante `flutter_launcher_icons` en `pubspec.yaml`. La pauta de clase muestra Android e iOS; este proyecto solo declara Android, por eso la configuración deja `ios: false`.

## Requisitos del curso y referencia actual de Play Console

Revisado el 30 de noviembre de 2026 con la ayuda oficial enlazada al final de esta página.

- Ícono: PNG de 32 bits, 512 × 512 px, con alfa y máximo 1 MB.
- Imagen destacada: JPEG o PNG de 24 bits sin alfa, 1024 × 500 px.
- Capturas telefónicas: la actividad solicita entre 2 y 4; Play Console admite entre 2 y 8. La recomendación de la actividad es usar 4 capturas verticales de 1080 × 1920 px.
- Revisión actual de Google: cada lado de las capturas de teléfono debe medir 320–3840 px y el archivo no debe exceder 8 MB. Para explorar formatos de recomendación, Google sugiere al menos cuatro capturas de 1080 px en orientación 9:16 o 16:9. Las capturas deben mostrar la experiencia real de la aplicación.
- Texto de tienda: título hasta 30 caracteres, descripción breve hasta 80 y descripción completa hasta 4000.

La ficha del curso indica como referencia una proporción máxima 2:1; se mantiene esa proporción más estricta al exportar futuras capturas cuando sea posible. Revisa la ayuda oficial antes de publicar porque Play Console puede actualizar sus requisitos.

## Capturas reales que faltan

Después de ejecutar la app, guarda de 2 a 4 capturas limpias y del mismo dispositivo en `KIT_PUBLICACION_APP/03_capturas_reales/`: listado, detalle abierto desde el QR, formulario de inspección e historial con foto si ese flujo funciona. No inventes interfaz ni uses los recuadros de las plantillas como captura.

## Fuentes

- Actividad y ejemplo adjuntos en esta conversación.
- [Requisitos oficiales de elementos gráficos de Play Console](https://support.google.com/googleplay/android-developer/answer/9866151)
- [Buenas prácticas oficiales para la ficha](https://support.google.com/googleplay/android-developer/answer/13393723)
