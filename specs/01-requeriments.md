# Requerimientos

## Requerimientos Funcionales
- RF-28: Autenticar técnicos con correo y contraseña y bloquear pantallas privadas sin sesión.
- RF-29: Consultar y listar señaléticas desde Cloud Firestore y abrir su ficha.
- RF-30: Crear una nueva señalética con formulario validado y guardarla en Firestore.
- RF-31 y RF-32: Abrir la cámara real, tomar foto, mostrar vista previa y asociarla a la inspección.
- RF-33 y RF-43: Escanear un código QR con la cámara para identificar una señalética existente.
- RF-34: Registrar inspecciones vinculadas a una señalética con fecha, técnico y datos obligatorios.
- RF-35: Seleccionar estado de conservación desde opciones fijas (Bueno, Regular, Malo).
- RF-37: Registrar observaciones técnicas y recomendaciones.
- RF-41: Generar un código QR único por cada señalética usando solo su ID.
- RF-42: Descargar o compartir el código QR generado.
- RF-44: Mostrar la ficha de la señalética identificada por QR.
- RF-45: Consultar historial de inspecciones ordenado de más reciente a más antigua.

## Requerimientos No Funcionales
- RNF-01: Mensajes claros ante errores de login, QR desconocido, sin permiso de cámara o sin conexión.
- RNF-02: Reglas de seguridad en Firestore y Storage para usuarios autenticados.
- RNF-03: No subir claves ni archivos de firma al repositorio.