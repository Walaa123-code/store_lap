import 'package:bloc/bloc.dart';

import '../model/lab_data.dart';
import 'lab_state.dart';

class LapCubit extends Cubit<LapState> {
  LapCubit() : super(LapInitial());

  LabData lap = LabData();

  getDataCubit() async {
    emit(HomeLoadingState());
    emit(HomeSuccessState(lap: await lap.getData()));
  }
}
