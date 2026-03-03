import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../services/api_service.dart';

class CreateAttendanceScreen extends StatefulWidget {
  @override
  _CreateAttendanceScreenState createState() => _CreateAttendanceScreenState();
}

class _CreateAttendanceScreenState extends State<CreateAttendanceScreen> {
  final _subjectController = TextEditingController();
  final ApiService _apiService = ApiService();
  
  bool _isLoading = false;
  String? _generatedQrData;

  void _generateQr() async {
    FocusScope.of(context).unfocus();
    
    final subject = _subjectController.text.trim();
    if (subject.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Por favor, ingresa el nombre de la materia/evento'), backgroundColor: Colors.red),
      );
      return;
    }

    setState(() => _isLoading = true);

    final String dateString = DateTime.now().toIso8601String();
    final result = await _apiService.createAttendance(subject, dateString);

    setState(() => _isLoading = false);

    if (result['success']) {
      setState(() {
        _generatedQrData = result['qrCode'];
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Sesión de asistencia creada con éxito'), backgroundColor: Colors.green),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al crear la sesión'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Generar QR de Asistencia'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            TextField(
              controller: _subjectController,
              decoration: InputDecoration(
                labelText: 'Materia / Clase',
                prefixIcon: Icon(Icons.class_),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _isLoading ? null : _generateQr,
                icon: _isLoading 
                    ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : Icon(Icons.qr_code),
                label: Text('Generar QR', style: TextStyle(fontSize: 16)),
              ),
            ),
            SizedBox(height: 48),
            if (_generatedQrData != null) ...[
              Text(
                'Los alumnos deben escanear este código:',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5)),
                  ]
                ),
                child: QrImageView(
                  data: _generatedQrData!,
                  version: QrVersions.auto,
                  size: 250.0,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _subjectController.dispose();
    super.dispose();
  }
}
