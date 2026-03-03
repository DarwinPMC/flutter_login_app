import 'package:flutter/material.dart';
import '../models/user.dart';
import 'attendance_list_screen.dart';
import 'qr_scanner_screen.dart';
import 'create_attendance_screen.dart';
import 'attendance_report_screen.dart';

class HomeScreen extends StatelessWidget {
  final User user;

  const HomeScreen({Key? key, required this.user}) : super(key: key);

  void _logout(BuildContext context) {
    Navigator.of(context).pushReplacementNamed('/'); // Asumiendo que '/' es login en main.dart o usar pushAndRemoveUntil
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard - ${user.name}'),
        actions: [
          IconButton(
            icon: Icon(Icons.exit_to_app),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      child: Icon(Icons.person, size: 40),
                    ),
                    SizedBox(height: 10),
                    Text(
                      user.name,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Rol: ${user.role.toUpperCase()}',
                      style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),
            Expanded(
              child: ListView(
                children: _buildMenuOptions(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildMenuOptions(BuildContext context) {
    List<Widget> options = [];

    // Opciones generales (Alumno y Docente)
    if (user.role == 'alumno' || user.role == 'docente' || user.role == 'admin') {
      options.add(
        _MenuCard(
          title: 'Mis Asistencias',
          icon: Icons.list_alt,
          color: Colors.blue,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => AttendanceListScreen(user: user)),
            );
          },
        ),
      );
    }

    // Escanear QR (Principalmente Alumnos)
    if (user.role == 'alumno') {
      options.add(
        _MenuCard(
          title: 'Registrar Asistencia (Escáner QR)',
          icon: Icons.qr_code_scanner,
          color: Colors.orange,
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => QRScannerScreen(user: user)),
            );
          },
        ),
      );
    }

    // Opciones de Docente/Admin
    if (user.role == 'docente' || user.role == 'admin') {
      options.add(
        _MenuCard(
          title: 'Generar QR de Asistencia',
          icon: Icons.qr_code,
          color: Colors.green,
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => CreateAttendanceScreen()));
          },
        ),
      );
      options.add(
        _MenuCard(
          title: 'Reportes de Asistencia',
          icon: Icons.bar_chart,
          color: Colors.purple,
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (context) => AttendanceReportScreen()));
          },
        ),
      );
    }

    return options;
  }
}

class _MenuCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _MenuCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
