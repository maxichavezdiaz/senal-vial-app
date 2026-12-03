# Kit de publicación académica de Señal Vial

Este kit adapta la ficha de actividad de material gráfico a la aplicación Android **Señal Vial**. Incluye identidad visual, ícono, siete capturas reales del APK release ejecutándose en emulador, cuatro composiciones promocionales con capturas reales, imagen destacada, textos ASO con conteo de caracteres y declaración de privacidad, maqueta académica y registro de prompts y reflexión.

## Estado de la entrega

- **01_identidad_visual**: `identidad_visual.png` (1600 × 1000) e `identidad_visual.md` completos.
- **02_icono**: `icon_512x512.png` (512 × 512 px, PNG RGBA de 32 bits, 16,9 KB) completo y vinculado en `pubspec.yaml` mediante `flutter_launcher_icons`.
- **03_capturas_reales**: 7 capturas reales tomadas desde el APK release ejecutado en `Medium Phone API 37.0` (`captura_01_login.png` a `captura_07_historial.png`), exportadas en PNG RGB de 24 bits sin canal alfa.
- **04_imagenes_promocionales**: `promocional_01.png` a `promocional_04.png` (1080 × 1920 px, PNG RGB de 24 bits sin alfa) con capturas reales integradas dentro del marco de teléfono.
- **05_imagen_destacada**: `feature_graphic_1024x500.png` (1024 × 500 px, PNG RGB de 24 bits sin alfa) actualizado para reflejar las funciones reales (`Registros · QR · historial técnico`).
- **06_textos_play_store**: `ficha_play_store.md` y `ficha_play_store.txt` con conteo exacto de caracteres, cinco términos clave, categoría sugerida y texto de privacidad/permisos.
- **07_maqueta**: `maqueta_ficha.png` actualizada con el ícono, la imagen destacada y las cuatro piezas promocionales con capturas reales. Marcada como maqueta académica no publicada.
- **08_prompts_y_reflexion**: `prompts_y_reflexion.md` con prompts, decisiones críticas, iteraciones y reflexión documentada.

## Carpetas

1. `01_identidad_visual`: tablero de identidad PNG y decisiones en texto.
2. `02_icono`: PNG de 512 × 512 para la ficha.
3. `03_capturas_reales`: 7 capturas auténticas de la app instalada.
4. `04_imagenes_promocionales`: 4 piezas promocionales verticales 1080 × 1920 con capturas reales.
5. `05_imagen_destacada`: imagen destacada 1024 × 500, PNG RGB sin canal alfa.
6. `06_textos_play_store`: textos ASO, conteos, términos clave y privacidad.
7. `07_maqueta`: maqueta académica de ficha con capturas reales integradas.
8. `08_prompts_y_reflexion`: prompts utilizados, ajustes aplicados y reflexión.

## Revisión técnica de Google Play

- Ícono: 512 × 512 px, PNG RGBA 32 bits, < 1 MB.
- Imagen destacada: 1024 × 500 px, PNG RGB 24 bits sin alfa, < 15 MB.
- Capturas reales: 7 imágenes en PNG RGB 24 bits sin alfa, 1080 × 2400 px, < 8 MB cada una (con piezas promocionales 1080 × 1920 en relación 9:16 dentro del límite 2:1).
- Textos: nombre 10/30, descripción breve 73/80, descripción completa 777/4000 caracteres.

Las referencias oficiales vigentes están en `assets/store_listing/README.md`.
