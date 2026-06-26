import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/patient/patient_bloc.dart';
import '../models/patient.dart';

class UserView extends StatelessWidget {
  const UserView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Health Dashboard')),
      body: BlocBuilder<PatientBloc, PatientState>(
        builder: (context, state) {
          // In a real app, we would identify the patient by their logged-in user ID.
          // Here, we'll just show the first patient as a placeholder.
          if (state is PatientLoaded && state.patients.isNotEmpty) {
            final patient = state.patients.first;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle(context, 'Personal Data'),
                  _buildDataTile('Name', '${patient.firstname} ${patient.lastname}'),
                  _buildDataTile('Height', '${patient.height} cm'),
                  _buildDataTile('Weight', '${patient.weight} kg'),
                  _buildDataTile('Blood Pressure', patient.bloodPressure),
                  const SizedBox(height: 24),
                  _buildSectionTitle(context, 'Medical History'),
                  Card(
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: patient.history.length,
                      separatorBuilder: (context, index) => const Divider(height: 1),
                      itemBuilder: (context, index) => ListTile(
                        leading: const Icon(Icons.history),
                        title: Text(patient.history[index]),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _buildSectionTitle(context, 'Active Prescriptions'),
                  const Card(
                    child: ListTile(
                      leading: Icon(Icons.medication, color: Colors.blue),
                      title: Text('Amoxicillin 500mg'),
                      subtitle: Text('Take twice daily for 7 days'),
                    ),
                  ),
                ],
              ),
            );
          }
          return const Center(child: Text('Loading your health data...'));
        },
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
          color: Theme.of(context).primaryColor,
        ),
      ),
    );
  }

  Widget _buildDataTile(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          Text(value),
        ],
      ),
    );
  }
}
