# Historias de usuario

## HU-01 Iniciar sesión

Como técnico, quiero ingresar con correo y contraseña para acceder a mis señaléticas.
- Credenciales válidas abren inicio técnico.
- Credenciales inválidas muestran error y no abren áreas privadas.
- Cerrar sesión vuelve al ingreso.

## HU-02 Consultar señaléticas

Como técnico, quiero listar las señaléticas propias para elegir un activo.
- Se muestran carga, error y estado vacío.
- Al pulsar un activo se abre su ficha.

## HU-03 Crear señalética

Como técnico, quiero registrar un activo nuevo desde terreno.
- Campos obligatorios no aceptan vacío.
- Se asigna ID estable que resuelve el QR.
- Firestore guarda UID creador y campos acordados.

## HU-04 Resolver QR

Como técnico, quiero escanear una señal para abrir su ficha.
- Se solicita cámara y muestra visor.
- QR válido abre la ficha; QR desconocido permite reintentar con mensaje.
- Cada lectura se procesa una vez.

## HU-05 Registrar inspección

Como técnico, quiero registrar estado, observación y recomendación.
- Estado se escoge de opciones controladas.
- Observación es obligatoria.
- Se guardan fecha/hora y UID.
- Se actualiza el estado actual del activo.

## HU-06 Previsualizar foto durante la inspección

Como técnico, quiero tomar y previsualizar una foto mientras completo una inspección.
- La cámara devuelve una imagen y la vista previa aparece en el formulario.
- La foto es temporal, opcional y no se guarda en Firestore ni en Firebase Storage.
- Si no se concede permiso de cámara, se muestra un mensaje y la inspección de texto puede continuar.

## HU-07 Revisar historial

Como técnico, quiero ver inspecciones previas de una señalética.
- El historial pertenece al activo seleccionado.
- Se ordena de más reciente a más antigua.
- Cada fila muestra fecha, técnico, estado y observación.
