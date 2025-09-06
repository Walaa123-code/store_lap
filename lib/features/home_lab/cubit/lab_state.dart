
import '../model/lab_model.dart';

sealed class LapState {}

final class LapInitial extends LapState {}
final class HomeLoadingState extends LapState {}
final class HomeSuccessState extends LapState {
  final List<LapModel> lap;

  HomeSuccessState({required this.lap});
}
