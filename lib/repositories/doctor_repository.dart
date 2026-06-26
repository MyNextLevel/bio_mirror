import '../models/doctor.dart';
import '../services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DoctorRepository {
  final FirestoreService _firestoreService;

  DoctorRepository({required FirestoreService firestoreService})
      : _firestoreService = firestoreService;

  Future<List<Doctor>> getDoctors() async {
    final snapshot = await FirebaseFirestore.instance.collection('doctors').get();
    return snapshot.docs.map((doc) => Doctor.fromMap(doc.data())).toList();
  }

  Future<void> addDoctor(Doctor doctor) async {
    await _firestoreService.saveDoctor(doctor);
  }
}
