# Historias de Usuario

## HU-01: Inicio de sesión (RF-28)
- Como técnico, quiero iniciar sesión con correo y contraseña para acceder a las señaléticas.
- Dado que estoy en el login, cuando ingreso credenciales válidas, entonces entro al listado.
- Dado que ingreso una clave incorrecta, cuando intento entrar, entonces veo un mensaje de error.

## HU-02: Consultar y crear señaléticas (RF-29, RF-30)
- Como técnico, quiero ver el listado y crear nuevas señaléticas para mantener actualizado el catastro.
- Dado que completo el formulario con datos válidos, cuando guardo, entonces la señalética aparece en Firestore.

## HU-03: Generar, descargar y escanear QR (RF-33, RF-41, RF-42, RF-43, RF-44)
- Como técnico, quiero generar, compartir y escanear el QR de una señalética para abrir su ficha rápido.
- Dado que escaneo un QR registrado, cuando se lee, entonces se abre la ficha correcta.
- Dado que escaneo un QR inexistente, cuando se lee, entonces veo un aviso de error.

## HU-04: Inspección con fotografía e historial (RF-31, RF-32, RF-34, RF-35, RF-37, RF-45)
- Como técnico, quiero registrar una inspección con foto y ver el historial para llevar control del estado.
- Dado que tomo una foto real y guardo la inspección, cuando termina el proceso, entonces queda en Firestore, la foto en Storage y aparece en el historial.