import 'package:bloc/bloc.dart';
import 'package:traveling_app/cubit/home_state.dart';
import 'package:traveling_app/service/api_service.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeLoadingState()) {
    callApiService();
  }
  Future<void> callApiService() async {
    try {
      final result = await ApiService.getAllMountains();
      emit(HomeLoadedState(data: result));
    } catch (e) {
      emit(HomeErrorState(errorText: e.toString()));
    }
  }
}
