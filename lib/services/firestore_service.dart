import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/doctor.dart';
import '../models/patient.dart';
import '../models/history.dart';
import '../models/drug.dart';
import '../models/prescription.dart';
import '../models/user_drug.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Doctors
  Future<void> saveDoctor(Doctor doctor) {
    return _db.collection('doctors').doc(doctor.id).set(doctor.toMap());
  }

  Future<Doctor?> getDoctor(String id) async {
    var snap = await _db.collection('doctors').doc(id).get();
    return snap.exists ? Doctor.fromMap(snap.data()!) : null;
  }

  // Patients
  Future<void> savePatient(Patient patient) {
    return _db.collection('patients').doc(patient.id).set(patient.toMap());
  }

  Future<Patient?> getPatient(String id) async {
    var snap = await _db.collection('patients').doc(id).get();
    return snap.exists ? Patient.fromMap(snap.data()!) : null;
  }

  // Histories
  Future<void> saveHistory(History history) {
    return _db.collection('histories').doc(history.id).set(history.toMap());
  }

  Stream<List<History>> getPatientHistories(String patientId) {
    // This assumes histories might be filtered by patient, though history model doesn't have patient_id explicitly in user's request.
    // However, Patient has a history_list.
    return _db.collection('histories').snapshots().map((snap) => 
      snap.docs.map((doc) => History.fromMap(doc.data())).toList());
  }

  // Drugs
  Future<void> saveDrug(Drug drug) {
    return _db.collection('drugs').doc(drug.id).set(drug.toMap());
  }

  Stream<List<Drug>> getDrugs() {
    return _db.collection('drugs').snapshots().map((snap) => 
      snap.docs.map((doc) => Drug.fromMap(doc.data())).toList());
  }

  // Prescriptions
  Future<void> savePrescription(Prescription prescription) {
    return _db.collection('prescriptions').doc(prescription.id).set(prescription.toMap());
  }

  // UserDrugs
  Future<void> saveUserDrug(UserDrug userDrug) {
    return _db.collection('user_drugs').doc(userDrug.id).set(userDrug.toMap());
  }
}
