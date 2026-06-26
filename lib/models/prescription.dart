import 'package:cloud_firestore/cloud_firestore.dart';

class Prescription {
  final String id;
  final List<String> userDrugIdList;
  final String name;
  final DateTime date;
  final String patientId;
  final String historyId;

  Prescription({
    required this.id,
    required this.userDrugIdList,
    required this.name,
    required this.date,
    required this.patientId,
    required this.historyId,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_drug_id_list': userDrugIdList,
      'name': name,
      'date': Timestamp.fromDate(date),
      'patient_id': patientId,
      'history_id': historyId,
    };
  }

  factory Prescription.fromMap(Map<String, dynamic> map) {
    return Prescription(
      id: map['id'] ?? '',
      userDrugIdList: List<String>.from(map['user_drug_id_list'] ?? []),
      name: map['name'] ?? '',
      date: (map['date'] as Timestamp).toDate(),
      patientId: map['patient_id'] ?? '',
      historyId: map['history_id'] ?? '',
    );
  }
}
