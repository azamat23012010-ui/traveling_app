import 'package:traveling_app/models/mountain_model.dart';

abstract class HomeState {}

class HomeLoadingState extends HomeState {}

class HomeErrorState extends HomeState {
  final String errorText;
  HomeErrorState({required this.errorText});
}

class HomeLoadedState extends HomeState {
  final List<MountainModel> data;
  final int index;
  HomeLoadedState({required this.data, this.index = -1});
}
