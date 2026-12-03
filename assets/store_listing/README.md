# Kit gráfico y textual para Google Play

La entrega ordenada completa está en `KIT_PUBLICACION_APP/`. Este directorio conserva una copia espejo de los recursos principales exigidos en la estructura del repositorio (`icon_512x512.png`, `feature_graphic_1024x500.png` y las siete capturas reales `captura_01_login.png` a `captura_07_historial.png`).

## Identidad aplicada al proyecto

- Azul técnico `#173B63`, turquesa `#19B7A5`, ámbar `#F2A541`, gris claro `#EAF1F7` y blanco `#FFFFFF`.
- Títulos sugeridos: Poppins SemiBold. Texto: Inter Regular.
- Ícono de aplicación: rombo de señal vial con alerta, sin texto, vinculado al lanzador Android mediante `flutter_launcher_icons` en `pubspec.yaml` (`ios: false` porque el alcance es Android).

## Requisitos técnicos verificados

- **Ícono** (`icon_512x512.png`): PNG de 32 bits (RGBA), `512 × 512 px`, 16,9 KB (< 1 MB).
- **Imagen destacada** (`feature_graphic_1024x500.png`): PNG de 24 bits (RGB sin alfa), `1024 × 500 px` (< 15 MB).
- **Capturas reales** (`captura_01_login.png` a `captura_07_historial.png`): 7 capturas tomadas desde el APK release en `Medium Phone API 37.0`, PNG RGB de 24 bits sin alfa, `1080 × 2400 px`, < 8 MB cada una.
- **Piezas promocionales** (`KIT_PUBLICACION_APP/04_imagenes_promocionales/promocional_01.png` a `04.png`): `1080 × 1920 px` (relación 9:16 dentro del límite 2:1), PNG RGB de 24 bits sin alfa, con capturas reales integradas.
- **Textos de ficha** (`KIT_PUBLICACION_APP/06_textos_play_store/`): nombre `10/30`, descripción breve `73/80`, descripción completa `777/4000` caracteres.

## Fuentes

- [Requisitos oficiales de elementos gráficos de Play Console](https://support.google.com/googleplay/android-developer/answer/9866151)
- [Buenas prácticas oficiales para la ficha](https://support.google.com/googleplay/android-developer/answer/13393723)
