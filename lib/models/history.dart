import 'package:cloud_firestore/cloud_firestore.dart';

class History {
  final String id;
  final String name;
  final String type;
  final String doctorId;
  final String prescriptionId;
  final String description;
  final DateTime date;

  History({
    required this.id,
    required this.name,
    required this.type,
    required this.doctorId,
    required this.prescriptionId,
    required this.description,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'doctor_id': doctorId,
      'prescription_id': prescriptionId,
      'description': description,
      'date': Timestamp.fromDate(date),
    };
  }

  factory History.fromMap(Map<String, dynamic> map) {
    return History(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      type: map['type'] ?? '',
      doctorId: map['doctor_id'] ?? '',
      prescriptionId: map['prescription_id'] ?? '',
      description: map['description'] ?? '',
      date: (map['date'] as Timestamp).toDate(),
    );
  }
}
