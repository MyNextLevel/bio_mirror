import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/user_role.dart';

abstract class RoleEvent {}
class ChangeRole extends RoleEvent {
  final UserRole role;
  ChangeRole(this.role);
}

class RoleBloc extends Bloc<RoleEvent, UserRole> {
  RoleBloc() : super(UserRole.reception) {
    on<ChangeRole>((event, emit) => emit(event.role));
  }
}
