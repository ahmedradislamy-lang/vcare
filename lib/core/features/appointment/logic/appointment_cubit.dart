import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcare/core/utils/cache_helper.dart';
import 'package:vcare/core/features/appointment/data/appointment_repo.dart';
import 'package:vcare/core/features/appointment/logic/appointment_state.dart';

class AppointmentCubit extends Cubit<AppointmentState> {
  final AppointmentRepo appointmentRepo;

  AppointmentCubit(this.appointmentRepo) : super(AppointmentInitialState());

  final TextEditingController doctorIdController = TextEditingController();
  final TextEditingController startTimeController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  void bookAppointment() async {
    emit(AppointmentLoadingState());
    try {
      final token = CacheHelper.getData(key: 'token') ?? '';
      final response = await appointmentRepo.bookAppointment(
        doctorId: doctorIdController.text,
        startTime: startTimeController.text,
        notes: notesController.text,
        token: token,
      );

      if (response['status'] == true) {
        emit(AppointmentSuccessState(response['message'] ?? 'تم الحجز بنجاح'));
      } else {
        emit(AppointmentErrorState(response['message'] ?? 'فشل في عملية الحجز'));
      }
    } catch (e) {
      emit(AppointmentErrorState(e.toString()));
    }
  }
}