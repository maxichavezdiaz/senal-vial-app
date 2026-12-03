# Matriz de trazabilidad

Relación entre requerimientos, historias de usuario, especificaciones, commits reales del repositorio, casos de prueba y evidencias verificadas.

| Requerimiento | Historia | Spec | Tarea | Commit | Prueba | Evidencia |
|---|---|---|---|---|---|---|
| RF-28 | HU-01 | 01, 03, 05 | Auth y guardia de sesión | `b424e00`, `7d02c6e` | TC-01/02/03/17 | `TC-02-login-error.png`, `TC-13-release-validacion.png`, `TC-17-cerrar-sesion.png` |
| RF-29 | HU-02 | 01, 03, 04/05 | Consulta y ficha | `b424e00` | TC-04 | `TC-04-listado-firestore.png` |
| RF-30 | HU-03 | 01/02/04/05 | Crear señalética | `b424e00` | TC-13/16 | `TC-16-crear-senal.png`, `TC-04-listado-firestore.png` |
| RF-31 | HU-06 | 01/02/03/04 | Captura y vista previa temporal | `b424e00` | TC-07/08/15 | `TC-07-permiso-camara-denegado.png`, `TC-08-vista-previa-foto.png`, `TC-15-sin-foto-retenida.png` |
| RF-32 | Fuera de alcance por instrucción docente | 01/02/03/04 | No se guarda foto en la nube | `b424e00` | No aplica | `README.md`, `specs/00-context.md` |
| RF-33/43 | HU-04 | 01/02/03/05 | Escáner y resolución | `b424e00` | TC-05/06 | `QR-visor-camara.png` (lectura QR físico pendiente) |
| RF-34/37 | HU-05 | 01/02/04/05 | Guardar inspección | `b424e00` | TC-09/11/13 | `TC-09-10-inspeccion-historial.png`, `TC-11-error-sin-red.png` |
| RF-35 | HU-05 | 01/02/04 | Actualizar conservación | `b424e00` | TC-09 | `TC-09-10-inspeccion-historial.png` |
| RF-45 | HU-07 | 01/02/04/05 | Historial | `b424e00` | TC-10 | `TC-09-10-inspeccion-historial.png` |
| RNF-01 | HU-01–07 | 00/04 | Autenticación y reglas de Firestore | `b424e00` | TC-03/09/16 | `firestore.rules` desplegadas en `senal-vial`, `TC-04-listado-firestore.png` |
| RNF-02 | HU-01–07 | 01/05/06 | Validaciones/estados y pruebas unitarias | `b424e00`, `7d02c6e` | TC-02/07/11/13 | `test/senal_vial_test.dart`, `TC-11-error-sin-red.png`, `TC-13-release-validacion.png` |
