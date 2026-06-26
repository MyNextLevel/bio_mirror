import '../models/patient.dart';
import '../services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PatientRepository {
  final FirestoreService _firestoreService;

  PatientRepository({required FirestoreService firestoreService})
      : _firestoreService = firestoreService;

  Future<List<Patient>> getPatients() async {
    // Since FirestoreService doesn't have a getPatients list stream/future yet in the shared context,
    // I'll implement it here or assume I can extend FirestoreService.
    // Let's assume we can query the 'patients' collection.
    final snapshot = await FirebaseFirestore.instance.collection('patients').get();
    return snapshot.docs.map((doc) => Patient.fromMap(doc.data())).toList();
  }

  Future<void> addPatient(Patient patient) async {
    await _firestoreService.savePatient(patient);
  }

  Future<void> updatePatient(Patient patient) async {
    await _firestoreService.savePatient(patient);
  }

  Future<void> deletePatient(String patientId) async {
    await FirebaseFirestore.instance.collection('patients').doc(patientId).delete();
  }
}
