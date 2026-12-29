# Modelo de Datos

## Colección `senaleticas`
- `id`: texto único (ej: SIG-0001)
- `codigoQR`: texto igual al `id`, sin datos personales
- `nombre`: texto (tipo o nombre de la señal)
- `descripcion`: texto
- `ubicacionTexto`: texto
- `estadoActual`: Bueno, Regular o Malo
- `fechaInstalacion`: fecha y hora (Timestamp)
- `activa`: booleano

## Colección `inspecciones`
- `id`: texto único autogenerado
- `senaleticaId`: texto que apunta al `id` de la señalética
- `tecnicoUid`: identificador del técnico en Firebase Auth
- `tecnicoEmail`: correo del técnico
- `fechaHora`: fecha y hora (Timestamp)
- `estadoConservacion`: Bueno, Regular o Malo
- `observacion`: texto obligatorio
- `recomendacion`: texto opcional
- `fotoPath`: ruta en Firebase Storage
- `fotoUrl`: enlace de descarga de la fotografía

## Reglas de seguridad
- Firestore y Storage solo permiten lectura y escritura si `request.auth != null`.