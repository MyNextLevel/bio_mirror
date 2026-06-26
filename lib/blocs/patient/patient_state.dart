part of 'patient_bloc.dart';

abstract class PatientState extends Equatable {
  const PatientState();

  @override
  List<Object?> get props => [];
}

class PatientInitial extends PatientState {}

class PatientLoading extends PatientState {}

class PatientLoaded extends PatientState {
  final List<Patient> patients;
  final Patient? selectedPatient;
  final String? simulationResult;

  const PatientLoaded({
    required this.patients,
    this.selectedPatient,
    this.simulationResult,
  });

  PatientLoaded copyWith({
    List<Patient>? patients,
    Patient? selectedPatient,
    String? simulationResult,
  }) {
    return PatientLoaded(
      patients: patients ?? this.patients,
      selectedPatient: selectedPatient ?? this.selectedPatient,
      simulationResult: simulationResult ?? this.simulationResult,
    );
  }

  @override
  List<Object?> get props => [patients, selectedPatient, simulationResult];
}

class PatientError extends PatientState {
  final String message;
  const PatientError(this.message);

  @override
  List<Object?> get props => [message];
}
