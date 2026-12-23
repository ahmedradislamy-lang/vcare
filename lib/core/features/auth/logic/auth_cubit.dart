import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcare/core/utils/cache_helper.dart';
import 'package:vcare/core/features/auth/data/auth_repo.dart';
import 'package:vcare/core/features/auth/logic/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;

  AuthCubit(this.authRepo) : super(AuthInitialState());

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  void emitLoginStates() async {
    emit(AuthLoadingState());
    try {
      final response = await authRepo.login(
        email: emailController.text,
        password: passwordController.text,
      );

      if (response['status'] == true) {
        final token = response['data']['token'];
        await CacheHelper.saveData(key: 'token', value: token);
        emit(AuthSuccessState(response['message'] ?? 'تم تسجيل الدخول بنجاح'));
      } else {
        emit(AuthErrorState(response['message'] ?? 'حدث خطأ في البيانات'));
      }
    } catch (e) {
      emit(AuthErrorState(e.toString()));
    }
  }

  void emitRegisterStates() async {
    emit(AuthLoadingState());
    try {
      final response = await authRepo.register(
        name: nameController.text,
        email: emailController.text,
        phone: phoneController.text,
        password: passwordController.text,
        passwordConfirmation: passwordController.text,
        gender: 0,
      );

      if (response['status'] == true) {
        final token = response['data']['token'];
        await CacheHelper.saveData(key: 'token', value: token);
        emit(AuthSuccessState(response['message'] ?? 'تم إنشاء الحساب بنجاح'));
      } else {
        emit(AuthErrorState(response['message'] ?? 'حدث خطأ في البيانات'));
      }
    } catch (e) {
      emit(AuthErrorState(e.toString()));
    }
  }
}