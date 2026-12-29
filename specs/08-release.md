# Release

- Versión: v1.0.0
- Comando APK release: `flutter build apk --release`
- Ruta APK: `build/app/outputs/flutter-apk/app-release.apk`
- Comando AAB firmado: `flutter build appbundle --release`
- Ruta AAB: `build/app/outputs/bundle/release/app-release.aab`
- Firma: generada localmente con `keytool` y configurada en `android/key.properties` (fuera de GitHub).
- Cambios incluidos: autenticación, señaléticas, QR, cámara real, inspecciones con foto, historial y reglas de seguridad.
- Enlace GitHub Release: agregar aquí la URL después de publicar v1.0.0.