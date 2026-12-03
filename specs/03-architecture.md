# Arquitectura y decisiones

## Carpetas

- lib/app: inicialización, tema y guardia de sesión.
- lib/features/auth: registro e ingreso.
- lib/features/home: navegación del técnico.
- lib/features/senaleticas: modelo, lista, creación y ficha.
- lib/features/qr_scanner: cámara y búsqueda QR.
- lib/features/inspecciones: formulario, vista previa local opcional e historial.
- lib/data: consultas y escrituras Firebase.

La interfaz usa widgets Flutter estándar (Scaffold, AppBar, ListView, Form, StreamBuilder, botones). La capa de datos mantiene las operaciones remotas fuera de las pantallas.

## Flujo

~~~mermaid
flowchart TD
  A[main.dart] --> B[Firebase.initializeApp]
  B --> C[authStateChanges]
  C -->|sin sesión| D[Login y registro]
  C -->|sesión| E[Inicio técnico]
  E --> F[Lista Firestore]
  E --> G[Escáner QR]
  G --> H[Buscar señal]
  F --> I[Ficha]
  H --> I
  I --> J[Formulario inspección]
  J --> K[Cámara]
  J --> L[Firestore inspección y estado]
  K --> M[Vista previa temporal en pantalla]
  I --> N[Historial]
~~~

## Servicios

- Firebase Authentication: altas, inicio, estado y cierre de sesión.
- Cloud Firestore: senales_viales e inspecciones.
- mobile_scanner: lectura QR.
- image_picker: captura de foto y vista previa local temporal.

## Decisiones

1. Se conserva senales_viales para mantener los datos de la actividad previa; el modelo tolera campos opcionales antiguos.
2. UID identifica al técnico; la contraseña nunca se almacena en Firestore.
3. ID de documento es el QR principal; no se incluyen datos personales en el QR.
4. El filtrado en la app mejora la consulta, pero las reglas son la barrera real.
5. FieldValue.serverTimestamp usa reloj del servidor.
6. La vista previa de la foto no se sube y desaparece al cerrar el formulario.
7. Se prueba cámara/QR en dispositivo o emulador con cámara funcional.
