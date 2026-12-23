import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vcare/core/utils/cache_helper.dart';
import 'package:vcare/core/features/home/data/home_repo.dart';
import 'package:vcare/core/features/home/logic/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo homeRepo;

  HomeCubit(this.homeRepo) : super(HomeInitialState());

  void getHomeData() async {
    emit(HomeLoadingState());
    try {
      final token = CacheHelper.getData(key: 'token') ?? '';
      final response = await homeRepo.getHomeData(token);

      if (response['status'] == true) {
        final doctors = response['data'] ?? [];
        emit(HomeSuccessState(doctors));
      } else {
        emit(HomeErrorState(response['message'] ?? 'فشل في جلب البيانات'));
      }
    } catch (e) {
      emit(HomeErrorState(e.toString()));
    }
  }
}