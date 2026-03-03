class Attendance {
  final String id;
  final String date;
  final String subject;
  final String status; // 'Presente', 'Ausente', 'Tardanza'
  final String studentName; // Solo útil para reportes de admin/docente

  Attendance({
    required this.id,
    required this.date,
    required this.subject,
    required this.status,
    this.studentName = '',
  });

  factory Attendance.fromJson(Map<String, dynamic> json) {
    return Attendance(
      id: json['id'] ?? '',
      date: json['date'] ?? '',
      subject: json['subject'] ?? '',
      status: json['status'] ?? 'Ausente',
      studentName: json['studentName'] ?? '',
    );
  }
}
