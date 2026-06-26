part of 'patient_bloc.dart';

abstract class PatientEvent extends Equatable {
  const PatientEvent();

  @override
  List<Object?> get props => [];
}

class LoadPatients extends PatientEvent {}

class AddPatient extends PatientEvent {
  final Patient patient;
  const AddPatient(this.patient);

  @override
  List<Object?> get props => [patient];
}

class UpdatePatient extends PatientEvent {
  final Patient patient;
  const UpdatePatient(this.patient);

  @override
  List<Object?> get props => [patient];
}

class DeletePatient extends PatientEvent {
  final String patientId;
  const DeletePatient(this.patientId);

  @override
  List<Object?> get props => [patientId];
}

class SelectPatient extends PatientEvent {
  final Patient patient;
  const SelectPatient(this.patient);

  @override
  List<Object?> get props => [patient];
}

class RunSimulation extends PatientEvent {
  final Patient patient;
  const RunSimulation(this.patient);

  @override
  List<Object?> get props => [patient];
}
