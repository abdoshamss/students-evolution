import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../models/student_model.dart';

// Events
abstract class DashboardEvent {}

class LoadStudents extends DashboardEvent {}

// States
abstract class DashboardState {}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final List<StudentModel> students;
  DashboardLoaded(this.students);
}

class DashboardError extends DashboardState {
  final String message;
  DashboardError(this.message);
}

// Bloc
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial()) {
    on<LoadStudents>((event, emit) async {
      emit(DashboardLoading());
      try {
        // Simulate API call
        await Future.delayed(const Duration(seconds: 1));

        final List<StudentModel> students = [
          StudentModel(
            id: 1,
            name: 'Ali Mohamed',
            score: 120,
            status: 'Excellent',
          ),
          StudentModel(
            id: 2,
            name: 'Sara Ahmed',
            score: 95,
            status: 'Positive',
          ),
          StudentModel(
            id: 3,
            name: 'Yassin Omar',
            score: 45,
            status: 'Needs Attention',
          ),
          StudentModel(
            id: 4,
            name: 'Leila Hassan',
            score: 110,
            status: 'Excellent',
          ),
          StudentModel(
            id: 5,
            name: 'Omar Khalid',
            score: 30,
            status: 'Needs Attention',
          ),
        ];

        emit(DashboardLoaded(students));
      } catch (e) {
        emit(DashboardError(e.toString()));
      }
    });
  }
}
