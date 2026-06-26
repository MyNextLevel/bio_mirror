import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../models/patient.dart';
import '../../repositories/patient_repository.dart';

part 'patient_event.dart';
part 'patient_state.dart';

class PatientBloc extends Bloc<PatientEvent, PatientState> {
  final PatientRepository _patientRepository;

  PatientBloc({required PatientRepository patientRepository})
      : _patientRepository = patientRepository,
        super(PatientInitial()) {
    on<LoadPatients>(_onLoadPatients);
    on<AddPatient>(_onAddPatient);
    on<UpdatePatient>(_onUpdatePatient);
    on<DeletePatient>(_onDeletePatient);
    on<SelectPatient>(_onSelectPatient);
    on<RunSimulation>(_onRunSimulation);
  }

  Future<void> _onLoadPatients(LoadPatients event, Emitter<PatientState> emit) async {
    emit(PatientLoading());
    try {
      final patients = await _patientRepository.getPatients();
      emit(PatientLoaded(patients: patients));
    } catch (e) {
      emit(PatientError(e.toString()));
    }
  }

  Future<void> _onAddPatient(AddPatient event, Emitter<PatientState> emit) async {
    if (state is PatientLoaded) {
      try {
        await _patientRepository.addPatient(event.patient);
        final patients = await _patientRepository.getPatients();
        emit((state as PatientLoaded).copyWith(patients: patients));
      } catch (e) {
        emit(PatientError(e.toString()));
      }
    }
  }

  Future<void> _onUpdatePatient(UpdatePatient event, Emitter<PatientState> emit) async {
    if (state is PatientLoaded) {
      try {
        await _patientRepository.updatePatient(event.patient);
        final patients = await _patientRepository.getPatients();
        emit((state as PatientLoaded).copyWith(patients: patients));
      } catch (e) {
        emit(PatientError(e.toString()));
      }
    }
  }

  Future<void> _onDeletePatient(DeletePatient event, Emitter<PatientState> emit) async {
    if (state is PatientLoaded) {
      try {
        await _patientRepository.deletePatient(event.patientId);
        final patients = await _patientRepository.getPatients();
        emit((state as PatientLoaded).copyWith(patients: patients));
      } catch (e) {
        emit(PatientError(e.toString()));
      }
    }
  }

  void _onSelectPatient(SelectPatient event, Emitter<PatientState> emit) {
    if (state is PatientLoaded) {
      emit((state as PatientLoaded).copyWith(
        selectedPatient: event.patient,
        simulationResult: null, // Clear simulation result when patient changes
      ));
    }
  }

  Future<void> _onRunSimulation(RunSimulation event, Emitter<PatientState> emit) async {
    if (state is PatientLoaded) {
      final currentState = state as PatientLoaded;
      emit(currentState.copyWith(simulationResult: 'Running simulation...'));
      
      // Simulate some processing time
      await Future.delayed(const Duration(seconds: 2));
      
      // Mock simulation result
      final result = "Prognosis for ${event.patient.firstname}: Improving. 5-year stability: 85%.";
      
      emit(currentState.copyWith(simulationResult: result));
    }
  }
}
