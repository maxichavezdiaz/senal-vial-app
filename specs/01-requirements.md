# Requerimientos y criterios de aceptación

## Funcionales

| ID | Prioridad | Requerimiento | Criterio verificable |
|---|---|---|---|
| RF-28 | Obligatorio | Autenticar técnicos | Credenciales válidas abren la app; inválidas muestran error; cerrar sesión vuelve al ingreso; vistas privadas requieren sesión. |
| RF-29 | Obligatorio | Consultar señaléticas | Se listan documentos propios de Firestore y se puede abrir su ficha. |
| RF-30 | Obligatorio | Crear señalética | Formulario validado crea documento vinculado al UID con QR resoluble. |
| RF-31 | Obligatorio | Previsualizar foto | Se abre la cámara y se muestra una vista previa temporal en el formulario; no se guarda la imagen. |
| RF-32 | Fuera de alcance | Guardar foto en la nube | Firebase Storage no se utiliza por indicación del profesor. |
| RF-33 | Obligatorio | Leer QR | La cámara lee QR y la app procesa cada resultado una vez. |
| RF-43 | Obligatorio | Resolver QR | QR válido abre su ficha; desconocido informa el problema. |
| RF-34 | Obligatorio | Registrar inspección | Guarda señalética, fecha/hora, UID, estado y observación en Firestore. |
| RF-35 | Obligatorio | Actualizar conservación | Permite seleccionar Bueno, Regular o Malo y guarda el estado. |
| RF-37 | Obligatorio | Registrar observaciones | Guarda observación obligatoria y recomendación. |
| RF-45 | Obligatorio | Consultar historial | Muestra inspecciones de la señal abierta desde la más reciente. |

## No funcionales

| ID | Prioridad | Requerimiento | Criterio verificable |
|---|---|---|---|
| RNF-01 | Obligatorio | Seguridad | Firebase Authentication identifica al técnico y las reglas de Firestore limitan el acceso a sus datos. |
| RNF-02 | Obligatorio | Calidad UI | Validaciones y estados de carga, éxito, error y vacío comprensibles. |
| RNF-03 | Obligatorio | Privacidad | No versionar cuentas de servicio, claves privadas, contraseñas, tokens ni keystore. |
| RNF-04 | Obligatorio | Usabilidad | Interfaz legible, adaptable y con navegación clara. |
| RNF-05 | Obligatorio | Trazabilidad | RF → historia → especificación → tarea/commit real → prueba → evidencia. |
| RNF-06 | Obligatorio | Autoría | Declarar uso de IA y poder explicar/modificar el código. |

## Exclusiones

RF-38/39/40 offline/sincronización, RF-41/42 generación/descarga QR y RF-46 reemplazo/desactivación QR quedan fuera del MVP según la pauta.
