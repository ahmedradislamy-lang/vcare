import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcare/core/utils/cache_helper.dart';
import 'package:vcare/core/features/profile/data/profile_repo.dart';
import 'package:vcare/core/features/profile/logic/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepo profileRepo;

  ProfileCubit(this.profileRepo) : super(ProfileInitialState());

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  void getProfile() async {
    emit(ProfileLoadingState());
    try {
      final token = CacheHelper.getData(key: 'token') ?? '';
      final response = await profileRepo.getProfile(token);

      if (response['status'] == true) {
        final data = response['data'];
        nameController.text = data['name'] ?? '';
        emailController.text = data['email'] ?? '';
        phoneController.text = data['phone'] ?? '';
        emit(ProfileSuccessState(data));
      } else {
        emit(ProfileErrorState(response['message'] ?? 'فشل جلب البيانات'));
      }
    } catch (e) {
      emit(ProfileErrorState(e.toString()));
    }
  }

  void updateProfile() async {
    emit(ProfileLoadingState());
    try {
      final token = CacheHelper.getData(key: 'token') ?? '';
      final response = await profileRepo.updateProfile(
        name: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
        token: token,
      );

      if (response['status'] == true) {
        emit(ProfileUpdateSuccessState(response['message'] ?? 'تم التحديث بنجاح'));
      } else {
        emit(ProfileErrorState(response['message'] ?? 'فشل التحديث'));
      }
    } catch (e) {
      emit(ProfileErrorState(e.toString()));
    }
  }
}