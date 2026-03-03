import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AttendanceReportScreen extends StatefulWidget {
  @override
  _AttendanceReportScreenState createState() => _AttendanceReportScreenState();
}

class _AttendanceReportScreenState extends State<AttendanceReportScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<dynamic>> _reportFuture;

  @override
  void initState() {
    super.initState();
    _reportFuture = _apiService.getAttendanceReport();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Reporte de Asistencias'),
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _reportFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error al cargar reporte: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No hay datos disponibles.'));
          }

          final reports = snapshot.data!;
          return ListView.separated(
            itemCount: reports.length,
            separatorBuilder: (context, index) => Divider(),
            itemBuilder: (context, index) {
              final item = reports[index];
              Color statusColor = item['status'] == 'Presente'
                  ? Colors.green
                  : (item['status'] == 'Ausente' ? Colors.red : Colors.orange);

              return ListTile(
                leading: CircleAvatar(
                  child: Text(item['studentName'][0]), // Inicial del nombre
                ),
                title: Text(item['studentName'], style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${item['subject']} - ${item['date']}'),
                trailing: Chip(
                  label: Text(
                    item['status'],
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  backgroundColor: statusColor,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
