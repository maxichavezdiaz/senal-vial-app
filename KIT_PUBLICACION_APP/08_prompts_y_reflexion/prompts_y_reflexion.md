# Prompts y reflexión del material de Señal Vial

## Instrucción de trabajo usada

“Guíate por la ficha de actividad de material gráfico, la pauta de Smart Inventory y la clase de Play Store. Adapta el kit existente a Señal Vial, describe solo funciones implementadas y utiliza capturas reales obtenidas desde la aplicación instalada.”

ChatGPT y Antigravity apoyaron la adaptación de identidad, la redacción ASO, la generación programática de piezas PNG con Python/Pillow (sin usar capturas ficticias generadas por IA) y la verificación de dimensiones y formatos. Las piezas se pueden abrir y retocar en Canva conservando Poppins SemiBold para títulos e Inter Regular para textos.

## Prompts utilizados

### Prompt 1 – Identidad visual

“Actúa como director/a de arte especializado/a en aplicaciones móviles. Analiza esta aplicación: Señal Vial, orientada a técnicos que registran señaléticas, las identifican por QR y documentan inspecciones con estado, observaciones, recomendaciones y vista previa temporal de fotografía. Propón una identidad visual que incluya: concepto de marca, personalidad, paleta de 4 a 5 colores con códigos HEX, dos tipografías disponibles en Canva, estilo de ícono y criterios para mantener consistencia entre las piezas. Justifica cada decisión. No inventes funcionalidades.”

### Prompt 2 – Conceptos de ícono

“Genera tres propuestas de ícono para una aplicación móvil llamada Señal Vial. Concepto: señal vial preventiva en rombo ámbar con signo de alerta sobre fondo azul técnico. Estilo minimalista, formas simples, alto contraste, composición centrada y coherente con esta paleta: #173B63, #19B7A5, #F2A541, #EAF1F7, #FFFFFF. Sin palabras, letras, marcas de agua ni mockup. Debe reconocerse claramente en tamaño pequeño y funcionar como ícono de aplicación.”

### Prompt 3 – Concepto de piezas promocionales

“Actúa como diseñador/a UX y especialista en marketing de aplicaciones. Para Señal Vial, propón cuatro composiciones promocionales verticales (propuesta de valor, funcionalidad principal, facilidad de uso y beneficio). Para cada una entrega: objetivo comunicacional, título de máximo 6 palabras, mensaje de máximo 12 palabras, sugerencia de composición y captura real que debería incorporarse. Mantén la paleta #173B63, #19B7A5, #F2A541, #EAF1F7 y #FFFFFF, tipografías Poppins e Inter y estilo técnico claro. No inventes funciones ni almacenamiento remoto de fotografías.”

### Prompt 4 – Fondo para imagen destacada

“Crea una composición horizontal 1024 × 500 para Señal Vial con un camino y una lista técnica estilizados usando la paleta #173B63, #19B7A5, #F2A541 y #FFFFFF. Deja espacio visual limpio a la izquierda para incorporar el título y la propuesta de valor. No incluyas pantallas ficticias ni promesas de publicación.”

### Prompt 5 – Texto de presentación (ASO)

“Actúa como especialista ASO. Redacta la ficha de Google Play para Señal Vial usando solo sus funciones reales: autenticación, consulta y creación de señaléticas, escaneo QR, registro de inspecciones con estado, observación y recomendación, vista previa temporal de fotografía e historial. Entrega: nombre de máximo 30 caracteres, descripción breve de máximo 80 caracteres, descripción completa de máximo 4.000 caracteres, cinco términos clave relevantes y un texto de privacidad. Indica el conteo exacto de caracteres.”

## Decisiones críticas e iteración

1. **Adaptación desde el caso de ejemplo**: Se reemplazó por completo Smart Inventory (productos, stock, movimientos y reportes) por el dominio real de Señal Vial (señaléticas, QR, inspecciones, conservación e historial).
2. **Eliminación de promesas inexistentes tras la exclusión de Storage**: Al revisar las piezas iniciales, la imagen destacada decía “evidencia fotográfica” y la pieza promocional 4 mencionaba “fotos asociadas” en el historial. Ambas fueron corregidas a “historial técnico” y “Consulta inspecciones previas desde la más reciente.” para no engañar sobre una persistencia de fotos que no existe.
3. **Sustitución de plantillas por capturas reales**: Tras desplegar `firestore.rules` vigentes y probar el APK release (`0.1.0+1`) en `Medium Phone API 37.0`, se obtuvieron 7 capturas reales sin datos personales y se insertaron en las 4 piezas promocionales (`1080 × 1920`) y en la maqueta (`maqueta_ficha.png`).
4. **Verificación técnica**: Se comprobaron formatos y límites: ícono `512 × 512` PNG RGBA (16,9 KB), imagen destacada `1024 × 500` PNG RGB 24 bits sin alfa, capturas en PNG RGB 24 bits sin alfa, nombre `10/30`, descripción breve `73/80` y descripción completa `777/4000`.

## Reflexión individual

1. **¿Qué propuesta generada con IA seleccionaste y por qué?**
   Se seleccionó el ícono de señal preventiva en forma de rombo ámbar (`#F2A541`) con borde blanco y signo de exclamación sobre fondo azul técnico (`#173B63`), porque comunica de inmediato seguridad y señalización vial y mantiene alto contraste incluso reducido al tamaño del launcher Android.

2. **¿Qué cambios tuviste que realizar para que el resultado fuera adecuado para tu aplicación?**
   Se descartaron los conceptos de inventario/cajas del ejemplo guía, se ajustaron las cuatro piezas promocionales y la imagen destacada para eliminar cualquier mención a almacenamiento remoto de fotografías, se corrigió el diseño del texto para mantener brevedad y se insertaron capturas reales tomadas directamente de la app instalada.

3. **¿Cómo verificaste que las imágenes y los textos representan funciones reales?**
   Contrastando cada frase y captura contra el código en `lib/` (`auth_page.dart`, `senal_list_page.dart`, `create_senal_page.dart`, `qr_scanner_page.dart`, `inspection_form_page.dart`, `senal_detail_page.dart`), las reglas de `firestore.rules` y la ejecución real del APK release en emulador Android.

4. **¿Qué mejorarías si tuvieras más tiempo?**
   Completaría las capturas en un dispositivo físico apuntando a un código QR impreso real (para capturar la resolución automática de ficha desde el lector), exportaría la maqueta final con tipografías Poppins/Inter nativas desde Canva y añadiría soporte opcional de almacenamiento seguro de imágenes si se habilitara Firebase Storage en una versión posterior.
