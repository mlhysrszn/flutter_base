import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_base/presentation/screen/home/bloc/home_event.dart';
import 'package:flutter_base/presentation/screen/home/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeInitial()) {
    on<HomeInitialized>(_onHomeInitialized);
    on<HomeRefreshRequested>(_onHomeRefreshRequested);
  }

  Future<void> _onHomeInitialized(
    HomeInitialized event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      // Simulate async operation
      await Future.delayed(const Duration(milliseconds: 500));
      emit(const HomeLoaded(message: 'Welcome to Flutter Base!'));
    } catch (e) {
      emit(HomeError(message: 'Failed to load home data: $e'));
    }
  }

  Future<void> _onHomeRefreshRequested(
    HomeRefreshRequested event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());
    try {
      // Simulate async operation
      await Future.delayed(const Duration(milliseconds: 500));
      emit(const HomeLoaded(message: 'Data refreshed successfully!'));
    } catch (e) {
      emit(HomeError(message: 'Failed to refresh: $e'));
    }
  }
}
