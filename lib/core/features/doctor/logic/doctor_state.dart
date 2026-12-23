abstract class DoctorState {}

class DoctorInitialState extends DoctorState {}

class DoctorLoadingState extends DoctorState {}

class DoctorSuccessState extends DoctorState {
  final List<dynamic> doctors;
  DoctorSuccessState(this.doctors);
}

class DoctorErrorState extends DoctorState {
  final String error;
  DoctorErrorState(this.error);
}