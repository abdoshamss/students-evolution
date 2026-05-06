import 'package:flutter_bloc/flutter_bloc.dart';

// Events
abstract class AnalysisEvent {}

class GetAnalysisData extends AnalysisEvent {}

// States
abstract class AnalysisState {}

class AnalysisInitial extends AnalysisState {}

class AnalysisLoading extends AnalysisState {}

class AnalysisLoaded extends AnalysisState {
  final List<double> weeklyData;
  final Map<String, double> distribution;
  final String aiInsight;

  AnalysisLoaded({
    required this.weeklyData,
    required this.distribution,
    required this.aiInsight,
  });
}

// Bloc
class AnalysisBloc extends Bloc<AnalysisEvent, AnalysisState> {
  AnalysisBloc() : super(AnalysisInitial()) {
    on<GetAnalysisData>((event, emit) async {
      emit(AnalysisLoading());
      await Future.delayed(const Duration(seconds: 1));

      emit(
        AnalysisLoaded(
          weeklyData: [3, 1, 4, 2, 5, 3, 4],
          distribution: {
            'Positive': 40,
            'Excellent': 30,
            'Warning': 15,
            'Critical': 15,
          },
          aiInsight:
              'Student Ali Mohamed shows 20% improvement this week. Consider promoting him to Class Monitor.',
        ),
      );
    });
  }
}
