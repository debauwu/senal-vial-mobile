# Señal Vial

App Android en Flutter y Firebase para consultar señaléticas, escanear códigos QR y registrar inspecciones con fotografía en la nube.

## Alcance
- Incluido: login/logout, listar y crear señaléticas, generar/descargar QR, escanear QR, inspecciones con foto real, estado (Bueno/Regular/Malo) e historial.
- No incluido: modo offline, mapa, panel web ni publicación pagada en Play Store.

## Tecnologías
Flutter, Dart, Firebase (Auth, Firestore, Storage), `image_picker`, `mobile_scanner`, `qr_flutter`, `share_plus`, `path_provider`.

## Instalación
1. Clonar el repo y entrar a la carpeta del proyecto.
2. Ejecutar `flutter pub get`.
3. Configurar Firebase con `flutterfire configure --platforms=android` (Auth, Firestore y Storage).
4. Ejecutar `flutter run`.

## Firebase y seguridad
- Firestore: colecciones `senaleticas` e `inspecciones`.
- Storage: `inspecciones/{senaleticaId}/{inspeccionId}.jpg`.
- Reglas: lectura y escritura solo si `request.auth != null`.
- Permisos Android: `INTERNET` y `CAMERA`. Claves y firma excluidas en `.gitignore`.

## Capturas
Ver capturas reales en `assets/store_listing/`.

## Compilación
Configurar `android/key.properties` con tu propio keystore local (no subir a Git):
- APK: `flutter build apk --release`
- AAB: `flutter build appbundle --release`

## Release
v1.0.0: `https://github.com/debauwu/senal-vial-mobile/releases/tag/v1.0.0`

## Uso de IA y recursos externos
Paquetes open source de pub.dev. Se usó IA como apoyo en guía, resolución de errores y documentación; todo fue revisado y probado por el estudiante..
