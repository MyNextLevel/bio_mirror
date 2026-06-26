import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/patient/patient_bloc.dart';
import '../blocs/doctor/doctor_bloc.dart';
import '../models/patient.dart';
import '../models/doctor.dart';
import 'package:uuid/uuid.dart';

class ReceptionView extends StatelessWidget {
  const ReceptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reception Dashboard')),
      body: Row(
        children: [
          const Expanded(flex: 2, child: PatientList()),
          const VerticalDivider(),
          Expanded(flex: 3, child: PatientForm()),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Reset form for new patient
          // This would ideally be handled by a specific event or local state
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

class PatientList extends StatelessWidget {
  const PatientList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PatientBloc, PatientState>(
      builder: (context, state) {
        if (state is PatientLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is PatientLoaded) {
          return ListView.builder(
            itemCount: state.patients.length,
            itemBuilder: (context, index) {
              final patient = state.patients[index];
              return ListTile(
                title: Text('${patient.firstname} ${patient.lastname}'),
                subtitle: Text('Dr. ${patient.doctorAssign}'),
                onTap: () {
                  context.read<PatientBloc>().add(SelectPatient(patient));
                },
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    context.read<PatientBloc>().add(DeletePatient(patient.id));
                  },
                ),
              );
            },
          );
        }
        return const Center(child: Text('No patients found'));
      },
    );
  }
}

class PatientForm extends StatefulWidget {
  const PatientForm({super.key});

  @override
  State<PatientForm> createState() => _PatientFormState();
}

class _PatientFormState extends State<PatientForm> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  final _bpController = TextEditingController();
  final _historyController = TextEditingController();
  String? _selectedDoctorId;
  Patient? _editingPatient;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _bpController.dispose();
    _historyController.dispose();
    super.dispose();
  }

  void _clearForm() {
    _firstNameController.clear();
    _lastNameController.clear();
    _heightController.clear();
    _weightController.clear();
    _bpController.clear();
    _historyController.clear();
    setState(() {
      _selectedDoctorId = null;
      _editingPatient = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PatientBloc, PatientState>(
      listener: (context, state) {
        if (state is PatientLoaded && state.selectedPatient != null) {
          final p = state.selectedPatient!;
          _firstNameController.text = p.firstname;
          _lastNameController.text = p.lastname;
          _heightController.text = p.height.toString();
          _weightController.text = p.weight.toString();
          _bpController.text = p.bloodPressure;
          _historyController.text = p.history.join(', ');
          setState(() {
            _selectedDoctorId = p.doctorAssign;
            _editingPatient = p;
          });
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _editingPatient == null ? 'Add New Patient' : 'Edit Patient',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _firstNameController,
                  decoration: const InputDecoration(labelText: 'First Name'),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                TextFormField(
                  controller: _lastNameController,
                  decoration: const InputDecoration(labelText: 'Last Name'),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                TextFormField(
                  controller: _heightController,
                  decoration: const InputDecoration(labelText: 'Height (cm)'),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                TextFormField(
                  controller: _weightController,
                  decoration: const InputDecoration(labelText: 'Weight (kg)'),
                  keyboardType: TextInputType.number,
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                TextFormField(
                  controller: _bpController,
                  decoration: const InputDecoration(labelText: 'Blood Pressure'),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                TextFormField(
                  controller: _historyController,
                  decoration: const InputDecoration(labelText: 'History (Optional)'),
                ),
                const SizedBox(height: 16),
                BlocBuilder<DoctorBloc, DoctorState>(
                  builder: (context, state) {
                    List<Doctor> doctors = [];
                    if (state is DoctorLoaded) {
                      doctors = state.doctors;
                    }
                    return DropdownButtonFormField<String>(
                      value: _selectedDoctorId,
                      decoration: const InputDecoration(labelText: 'Assign Doctor'),
                      items: doctors.map((d) {
                        return DropdownMenuItem(
                          value: d.id,
                          child: Text('${d.firstname} ${d.lastname}'),
                        );
                      }).toList(),
                      onChanged: (v) => setState(() => _selectedDoctorId = v),
                      validator: (v) => v == null ? 'Required' : null,
                    );
                  },
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final patient = Patient(
                            id: _editingPatient?.id ?? const Uuid().v4(),
                            firstname: _firstNameController.text,
                            lastname: _lastNameController.text,
                            height: double.parse(_heightController.text),
                            weight: double.parse(_weightController.text),
                            bloodPressure: _bpController.text,
                            history: _historyController.text.isNotEmpty
                                ? _historyController.text.split(',').map((e) => e.trim()).toList()
                                : [],
                            doctorAssign: _selectedDoctorId!,
                          );
                          if (_editingPatient == null) {
                            context.read<PatientBloc>().add(AddPatient(patient));
                          } else {
                            context.read<PatientBloc>().add(UpdatePatient(patient));
                          }
                          _clearForm();
                        }
                      },
                      child: Text(_editingPatient == null ? 'Save' : 'Update'),
                    ),
                    const SizedBox(width: 16),
                    TextButton(
                      onPressed: _clearForm,
                      child: const Text('Clear'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
