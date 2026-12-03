# Ficha comercial de Señal Vial

Contenido ASO para la ficha académica de Google Play, verificado con el alcance real de la versión `0.1.0+1`.

## Nombre (10 / 30 caracteres)

Señal Vial

## Tagline

Inspecciona y registra señaléticas en terreno.

## Descripción breve (73 / 80 caracteres)

Registra señaléticas viales y documenta sus inspecciones de conservación.

## Descripción completa (777 / 4.000 caracteres)

Señal Vial ayuda a técnicos a consultar señaléticas viales y registrar inspecciones de conservación desde Android.

Con la aplicación puedes:
- Crear y consultar señales con código, tipo, descripción, ubicación y estado.
- Localizar una señal escaneando su código QR.
- Registrar el estado, una observación y una recomendación técnica.
- Consultar el historial de inspecciones de cada señal.

La aplicación usa una cuenta para asociar los registros. Firebase Authentication gestiona el acceso y Cloud Firestore almacena las señaléticas y las inspecciones. Las fotos tomadas en el formulario solo aparecen como vista previa temporal y no se guardan.

Señal Vial organiza la información que ingresa cada técnico; la exactitud de los registros depende de los datos proporcionados.

## Público objetivo

Técnicos y equipos responsables de inspeccionar o mantener señaléticas viales.

## Propuesta de valor

Centraliza las señaléticas, su identificación por QR y el historial de inspecciones en una aplicación móvil con acceso asociado a cada cuenta.

## Categoría sugerida

Negocios (propuesta académica por su uso técnico en terreno).

## Cinco términos clave

señalética vial · inspección vial · conservación de señales · registro técnico · código QR vial

## Privacidad y uso de permisos

La aplicación solicita permiso de cámara (`android.permission.CAMERA`) únicamente para escanear códigos QR de señaléticas y capturar una fotografía opcional en el formulario de inspección. La fotografía permanece solo como vista previa temporal en pantalla y no se sube ni almacena en servidores remotos. La cuenta técnica (correo e identificador UID mediante Firebase Authentication) y los datos de señaléticas e inspecciones ingresados se almacenan en Cloud Firestore restringidos por reglas de acceso por usuario autenticado.

## Textos alternativos sugeridos para las capturas

- Ícono: Señal vial ámbar con signo de alerta sobre fondo azul oscuro.
- Imagen destacada: Señal Vial para consultar señaléticas, leer QR y registrar inspecciones.
- Captura 1: Pantalla de inicio de sesión.
- Captura 2: Lista de señaléticas del técnico desde Firestore.
- Captura 3: Formulario de creación de señalética.
- Captura 4: Ficha de señalética con estado actualizado e historial.
- Captura 5: Escáner QR activo con cámara del dispositivo.
- Captura 6: Formulario de inspección con vista previa temporal de fotografía.
- Captura 7: Confirmación de inspección guardada en historial.
