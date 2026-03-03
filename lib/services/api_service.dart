import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Reemplaza esta URL con la ruta real de tu backend o API
  static const String baseUrl = 'https://tu-api-backend.com/api'; 

  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        
        // Asignamos un rol mockeado según el email para poder probar la UI fácilmente
        String mockRole = 'alumno';
        if (email.contains('admin')) mockRole = 'admin';
        else if (email.contains('docente')) mockRole = 'docente';

        // Modificamos el data para incluir el mock directamente
        data['user'] = {
          'id': '123',
          'name': 'Usuario Prueba',
          'email': email,
          'role': mockRole,
        };

        return {
          'success': true,
          'data': data,
        };
      } else {
        return {
          'success': false,
          'message': 'Error en la autenticación (Cod: ${response.statusCode})',
        };
      }
    } catch (e) {
      // Mocked success para permitir pruebas sin backend real
      await Future.delayed(Duration(seconds: 1));
      String mockRole = 'alumno';
      if (email.contains('admin')) mockRole = 'admin';
      else if (email.contains('docente')) mockRole = 'docente';

      return {
        'success': true,
        'data': {
          'token': 'mock_token',
          'user': {
            'id': '123',
            'name': 'Usuario Offline',
            'email': email,
            'role': mockRole,
            }
        },
      };
    }
  }

  // --- NUEVOS ENDPOINTS ---

  // Obtener lista de asistencias del usuario logueado
  Future<List<dynamic>> getAttendances(String userId) async {
    await Future.delayed(Duration(seconds: 1));
    return [
      {'id': '1', 'date': '2023-11-01', 'subject': 'Matemáticas', 'status': 'Presente'},
      {'id': '2', 'date': '2023-11-02', 'subject': 'Historia', 'status': 'Ausente'},
      {'id': '3', 'date': '2023-11-03', 'subject': 'Física', 'status': 'Presente'},
    ];
  }

  // Registrar asistencia escaneando QR
  Future<Map<String, dynamic>> scanQR(String studentId, String qrCodeData) async {
    await Future.delayed(Duration(seconds: 1));
    if (qrCodeData.isNotEmpty) {
      return {'success': true, 'message': 'Asistencia registrada correctamente'};
    }
    return {'success': false, 'message': 'Código QR inválido'};
  }

  // (Admin/Docente) Crear una nueva sesión de asistencia que genera un QR
  Future<Map<String, dynamic>> createAttendance(String subject, String date) async {
    await Future.delayed(Duration(seconds: 1));
    String uniqueCode = 'QR_${subject.toUpperCase()}_${DateTime.now().millisecondsSinceEpoch}';
    return {'success': true, 'qrCode': uniqueCode};
  }

  // (Admin) Obtener reporte de asistencias
  Future<List<dynamic>> getAttendanceReport() async {
    await Future.delayed(Duration(seconds: 1));
    return [
      {'studentName': 'Juan Pérez', 'date': '2023-11-01', 'subject': 'Matemáticas', 'status': 'Presente'},
      {'studentName': 'Ana Gómez', 'date': '2023-11-01', 'subject': 'Matemáticas', 'status': 'Tardanza'},
      {'studentName': 'Carlos Ruiz', 'date': '2023-11-01', 'subject': 'Matemáticas', 'status': 'Ausente'},
    ];
  }
}
