import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcare/core/di/dependency_injection.dart';
import 'package:vcare/core/features/appointment/logic/appointment_cubit.dart';
import 'package:vcare/core/features/appointment/presentation/screens/booking_screen.dart';
import 'package:vcare/core/features/auth/logic/auth_cubit.dart';
import 'package:vcare/core/features/auth/presentation/screens/login_screen.dart';
import 'package:vcare/core/features/auth/presentation/screens/register_screen.dart';
import 'package:vcare/core/features/doctor/logic/doctor_cubit.dart';
import 'package:vcare/core/features/doctor/presentation/filter_doctors_screen.dart';
import 'package:vcare/core/features/doctor/presentation/search_doctor_screen.dart';
import 'package:vcare/core/features/home/logic/home_cubit.dart';
import 'package:vcare/core/features/home/presentation/home_screen.dart';
import 'package:vcare/core/features/profile/logic/profile_cubit.dart';
import 'package:vcare/core/features/profile/presentation/screens/profile_screen.dart';

class Routes {
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String doctorSearch = '/doctor/search';
  static const String doctorFilter = '/doctor/filter';
  static const String booking = '/appointment/booking';
  static const String profile = '/profile';
}

class AppRouter {
  Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.login:
        return _page(
          settings,
          BlocProvider(create: (_) => getIt<AuthCubit>(), child: const LoginScreen()),
        );
      case Routes.register:
        return _page(
          settings,
          BlocProvider(create: (_) => getIt<AuthCubit>(), child: const RegisterScreen()),
        );
      case Routes.home:
        return _page(
          settings,
          BlocProvider(create: (_) => getIt<HomeCubit>(), child: const HomeScreen()),
        );
      case Routes.doctorSearch:
        return _page(
          settings,
          BlocProvider(create: (_) => getIt<DoctorCubit>(), child: const SearchDoctorScreen()),
        );
      case Routes.doctorFilter:
        return _page(
          settings,
          BlocProvider(create: (_) => getIt<DoctorCubit>(), child: const FilterDoctorsScreen()),
        );
      case Routes.booking:
        final doctorId = settings.arguments is String ? settings.arguments as String : null;
        return _page(
          settings,
          BlocProvider(
            create: (_) => getIt<AppointmentCubit>(),
            child: BookingScreen(initialDoctorId: doctorId),
          ),
        );
      case Routes.profile:
        return _page(
          settings,
          BlocProvider(create: (_) => getIt<ProfileCubit>(), child: const ProfileScreen()),
        );
      default:
        return null;
    }
  }

  MaterialPageRoute<dynamic> _page(RouteSettings settings, Widget child) {
    return MaterialPageRoute<dynamic>(settings: settings, builder: (_) => child);
  }
}
