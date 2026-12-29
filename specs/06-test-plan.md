# Plan de Pruebas

| ID | Escenario | Resultado esperado | Estado |
| --- | --- | --- | --- |
| TC-01 | Login con credenciales válidas | Acceso al listado | Pendiente |
| TC-02 | Login con clave incorrecta | Mensaje de error, sin sesión | Pendiente |
| TC-03 | Entrar a pantalla privada sin sesión | Redirección al login | Pendiente |
| TC-04 | Consultar señaléticas y generar QR | Lista real desde Firestore y QR visible | Pendiente |
| TC-05 | Escanear QR registrado | Abre la ficha correcta | Pendiente |
| TC-06 | Escanear QR desconocido | Aviso de que no existe | Pendiente |
| TC-07 | Denegar permiso de cámara | Mensaje claro sin bloquear la app | Pendiente |
| TC-08 | Capturar fotografía | Foto real con vista previa | Pendiente |
| TC-09 | Guardar inspección y foto | Registro en Firestore y foto en Storage | Pendiente |
| TC-10 | Consultar historial | Inspecciones ordenadas de nueva a antigua | Pendiente |
| TC-11 | Fallo de red al guardar | Error visible, sin éxito falso | Pendiente |
| TC-12 | Instalar APK release | Instala y ejecuta el flujo principal | Pendiente |