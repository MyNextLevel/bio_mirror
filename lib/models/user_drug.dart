import 'package:cloud_firestore/cloud_firestore.dart';

class UserDrug {
  final String id;
  final String drugId;
  final String duration;
  final String time;
  final DateTime startDate;

  UserDrug({
    required this.id,
    required this.drugId,
    required this.duration,
    required this.time,
    required this.startDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'drug_id': drugId,
      'duration': duration,
      'time': time,
      'start_date': Timestamp.fromDate(startDate),
    };
  }

  factory UserDrug.fromMap(Map<String, dynamic> map) {
    return UserDrug(
      id: map['id'] ?? '',
      drugId: map['drug_id'] ?? '',
      duration: map['duration'] ?? '',
      time: map['time'] ?? '',
      startDate: (map['start_date'] as Timestamp).toDate(),
    );
  }
}
