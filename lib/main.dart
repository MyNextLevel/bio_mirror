import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';
import 'services/firestore_service.dart';
import 'repositories/patient_repository.dart';
import 'repositories/doctor_repository.dart';
import 'blocs/patient/patient_bloc.dart';
import 'blocs/doctor/doctor_bloc.dart';
import 'blocs/role_bloc.dart';
import 'views/dashboard_scaffold.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final firestoreService = FirestoreService();
  final patientRepository = PatientRepository(firestoreService: firestoreService);
  final doctorRepository = DoctorRepository(firestoreService: firestoreService);

  runApp(MyApp(
    patientRepository: patientRepository,
    doctorRepository: doctorRepository,
  ));
}

class MyApp extends StatelessWidget {
  final PatientRepository patientRepository;
  final DoctorRepository doctorRepository;

  const MyApp({
    super.key,
    required this.patientRepository,
    required this.doctorRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: patientRepository),
        RepositoryProvider.value(value: doctorRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => PatientBloc(patientRepository: patientRepository)..add(LoadPatients()),
          ),
          BlocProvider(
            create: (context) => DoctorBloc(doctorRepository: doctorRepository)..add(LoadDoctors()),
          ),
          BlocProvider(
            create: (context) => RoleBloc(),
          ),
        ],
        child: MaterialApp(
          title: 'BioMirror Admin Panel',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.light),
            useMaterial3: true,
          ),
          home: const DashboardScaffold(),
        ),
      ),
    );
  }
}
