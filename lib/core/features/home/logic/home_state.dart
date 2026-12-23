abstract class HomeState {}

class HomeInitialState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeSuccessState extends HomeState {
  final List<dynamic> doctors;
  HomeSuccessState(this.doctors);
}

class HomeErrorState extends HomeState {
  final String error;
  HomeErrorState(this.error);
}