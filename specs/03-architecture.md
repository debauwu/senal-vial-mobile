# Arquitectura

- Plataforma: Flutter y Dart para Android.
- Organización de carpetas:
  - `lib/data/`: modelos (`Senaletica`, `Inspeccion`) y servicio de conexión con Firebase.
  - `lib/features/auth/`: pantalla de inicio de sesión.
  - `lib/features/senaleticas/`: listado, creación y ficha de detalle con QR e historial.
  - `lib/features/qr_scanner/`: escáner con cámara real.
  - `lib/features/inspecciones/`: formulario de inspección y captura de foto.
- Navegación: `StreamBuilder` en `main.dart` que controla si hay sesión activa para mostrar Login o Home.
- Backend: Firebase Authentication (acceso), Cloud Firestore (datos) y Firebase Storage (fotos).