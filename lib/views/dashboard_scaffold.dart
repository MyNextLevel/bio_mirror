import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/user_role.dart';
import '../blocs/role_bloc.dart';
import 'reception_view.dart';
import 'doctor_view.dart';
import 'user_view.dart';

class DashboardScaffold extends StatelessWidget {
  const DashboardScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RoleBloc, UserRole>(
      builder: (context, role) {
        return Scaffold(
          drawer: Drawer(
            child: ListView(
              children: [
                const DrawerHeader(
                  decoration: BoxDecoration(color: Colors.blue),
                  child: Text('BioMirror Admin Panel', style: TextStyle(color: Colors.white, fontSize: 24)),
                ),
                ListTile(
                  leading: const Icon(Icons.receipt),
                  title: const Text('Reception'),
                  selected: role == UserRole.reception,
                  onTap: () {
                    context.read<RoleBloc>().add(ChangeRole(UserRole.reception));
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.medical_services),
                  title: const Text('Doctor'),
                  selected: role == UserRole.doctor,
                  onTap: () {
                    context.read<RoleBloc>().add(ChangeRole(UserRole.doctor));
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.person),
                  title: const Text('Patient/User'),
                  selected: role == UserRole.user,
                  onTap: () {
                    context.read<RoleBloc>().add(ChangeRole(UserRole.user));
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
          body: _buildBody(role),
        );
      },
    );
  }

  Widget _buildBody(UserRole role) {
    switch (role) {
      case UserRole.reception:
        return const ReceptionView();
      case UserRole.doctor:
        return const DoctorView();
      case UserRole.user:
        return const UserView();
    }
  }
}
