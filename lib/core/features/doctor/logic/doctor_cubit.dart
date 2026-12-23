import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcare/core/features/doctor/data/doctor_repo.dart';
import 'package:vcare/core/features/doctor/logic/doctor_state.dart';

class DoctorCubit extends Cubit<DoctorState> {
  final DoctorRepo doctorRepo;

  DoctorCubit(this.doctorRepo) : super(DoctorInitialState());

  void searchDoctor(String name) async {
    emit(DoctorLoadingState());
    try {
      final response = await doctorRepo.searchDoctor(name);
      if (response['status'] == true) {
        emit(DoctorSuccessState(response['data'] ?? []));
      } else {
        emit(DoctorErrorState(response['message'] ?? 'لم يتم العثور على نتائج'));
      }
    } catch (e) {
      emit(DoctorErrorState(e.toString()));
    }
  }

  void filterDoctors(String cityId) async {
    emit(DoctorLoadingState());
    try {
      final response = await doctorRepo.filterDoctors(cityId);
      if (response['status'] == true) {
        emit(DoctorSuccessState(response['data'] ?? []));
      } else {
        emit(DoctorErrorState(response['message'] ?? 'لم يتم العثور على أطباء'));
      }
    } catch (e) {
      emit(DoctorErrorState(e.toString()));
    }
  }
}