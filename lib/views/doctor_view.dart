import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import '../blocs/patient/patient_bloc.dart';
import '../models/patient.dart';

class DoctorView extends StatelessWidget {
  const DoctorView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Doctor Dashboard')),
      body: Row(
        children: [
          const Expanded(
            flex: 1,
            child: PatientSidebar(),
          ),
          const VerticalDivider(),
          Expanded(
            flex: 3,
            child: BlocBuilder<PatientBloc, PatientState>(
              builder: (context, state) {
                if (state is PatientLoaded && state.selectedPatient != null) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildPatientProfile(context, state.selectedPatient!),
                        const SizedBox(height: 24),
                        _buildSimulationCard(context, state.selectedPatient!, state.simulationResult),
                        const SizedBox(height: 24),
                        _buildPrognosisChart(context),
                      ],
                    ),
                  );
                }
                return const Center(child: Text('Select a patient from the sidebar'));
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientProfile(BuildContext context, Patient patient) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Patient Profile', style: Theme.of(context).textTheme.headlineSmall),
            const Divider(),
            Text('Name: ${patient.firstname} ${patient.lastname}'),
            Text('Height: ${patient.height} cm'),
            Text('Weight: ${patient.weight} kg'),
            Text('Blood Pressure: ${patient.bloodPressure}'),
            Text('History: ${patient.history.join(", ")}'),
          ],
        ),
      ),
    );
  }

  Widget _buildSimulationCard(BuildContext context, Patient patient, String? result) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('BioMirror Simulation', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            const Text('Run a 5-year predictive simulation for this patient based on current vitals.'),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                context.read<PatientBloc>().add(RunSimulation(patient));
              },
              icon: const Icon(Icons.play_arrow),
              label: const Text('Run Simulation'),
            ),
            if (result != null) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(result, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPrognosisChart(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text('5-Year Prognosis Indicator', style: Theme.of(context).textTheme.titleMedium),
              const Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: 20, right: 20),
                  child: PrognosisLineChart(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class PatientSidebar extends StatelessWidget {
  const PatientSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PatientBloc, PatientState>(
      builder: (context, state) {
        if (state is PatientLoaded) {
          return ListView.builder(
            itemCount: state.patients.length,
            itemBuilder: (context, index) {
              final patient = state.patients[index];
              final isSelected = state.selectedPatient?.id == patient.id;
              return ListTile(
                title: Text('${patient.firstname} ${patient.lastname}'),
                selected: isSelected,
                onTap: () {
                  context.read<PatientBloc>().add(SelectPatient(patient));
                },
              );
            },
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}

class PrognosisLineChart extends StatelessWidget {
  const PrognosisLineChart({super.key});

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: const FlGridData(show: true),
        titlesData: const FlTitlesData(
          bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 22)),
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 28)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: true),
        lineBarsData: [
          LineChartBarData(
            spots: [
              const FlSpot(0, 3),
              const FlSpot(1, 2.8),
              const FlSpot(2, 4.5),
              const FlSpot(3, 4),
              const FlSpot(4, 5.5),
              const FlSpot(5, 6),
            ],
            isCurved: true,
            barWidth: 4,
            color: Theme.of(context).primaryColor,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(show: true, color: Theme.of(context).primaryColor.withOpacity(0.1)),
          ),
        ],
      ),
    );
  }
}
