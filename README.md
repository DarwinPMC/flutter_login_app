# Flutter Attendance App

Aplicación de gestión de asistencia con QR y autenticación.

## Requisitos Previos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versión 3.0.0 o superior)
- [Dart SDK](https://dart.dev/get-started/overview)
- Un emulador (Android/iOS) o dispositivo físico conectado.

## Instalación

1. Obtener las dependencias:
   ```bash
   flutter pub get
   ```

2. Ejecutar la aplicación:
   ```bash
   flutter run
   ```

## Credenciales de Prueba (Mock)

La aplicación utiliza un servicio de API mockeado para facilitar las pruebas sin un backend real. Puedes ingresar con cualquier contraseña y los siguientes correos para probar diferentes roles:

| Rol | Email |
| :--- | :--- |
| **Administrador** | `admin@test.com` |
| **Docente** | `docente@test.com` |
| **Alumno** | `alumno@test.com` |

## Características

- Inicio de sesión con roles diferenciados.
- Escaneo de QR para registrar asistencia.
- Generación de QR (Admin/Docente).
- Reportes de asistencia.
