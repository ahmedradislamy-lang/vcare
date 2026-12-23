abstract class AppointmentState {}

class AppointmentInitialState extends AppointmentState {}

class AppointmentLoadingState extends AppointmentState {}

class AppointmentSuccessState extends AppointmentState {
  final String message;
  AppointmentSuccessState(this.message);
}

class AppointmentErrorState extends AppointmentState {
  final String error;
  AppointmentErrorState(this.error);
}