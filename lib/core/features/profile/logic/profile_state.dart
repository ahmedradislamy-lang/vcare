abstract class ProfileState {}

class ProfileInitialState extends ProfileState {}

class ProfileLoadingState extends ProfileState {}

class ProfileSuccessState extends ProfileState {
  final Map<String, dynamic> userData;
  ProfileSuccessState(this.userData);
}

class ProfileUpdateSuccessState extends ProfileState {
  final String message;
  ProfileUpdateSuccessState(this.message);
}

class ProfileErrorState extends ProfileState {
  final String error;
  ProfileErrorState(this.error);
}