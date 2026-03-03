import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/attendance.dart';
import '../services/api_service.dart';

class AttendanceListScreen extends StatefulWidget {
  final User user;

  const AttendanceListScreen({Key? key, required this.user}) : super(key: key);

  @override
  _AttendanceListScreenState createState() => _AttendanceListScreenState();
}

class _AttendanceListScreenState extends State<AttendanceListScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<Attendance>> _attendancesFuture;

  @override
  void initState() {
    super.initState();
    _loadAttendances();
  }

  void _loadAttendances() {
    _attendancesFuture = _apiService.getAttendances(widget.user.id).then((data) {
      return data.map((json) => Attendance.fromJson(json)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Mis Asistencias'),
      ),
      body: FutureBuilder<List<Attendance>>(
        future: _attendancesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error al cargar asitencias: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No tienes asistencias registradas.'));
          }

          final attendances = snapshot.data!;
          return ListView.builder(
            itemCount: attendances.length,
            itemBuilder: (context, index) {
              final item = attendances[index];
              Color statusColor = item.status == 'Presente'
                  ? Colors.green
                  : (item.status == 'Ausente' ? Colors.red : Colors.orange);

              return Card(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: statusColor.withOpacity(0.2),
                    child: Icon(
                      item.status == 'Presente' ? Icons.check : Icons.close,
                      color: statusColor,
                    ),
                  ),
                  title: Text(item.subject, style: TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(item.date),
                  trailing: Text(
                    item.status,
                    style: TextStyle(color: statusColor, fontWeight: FontWeight.bold),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
