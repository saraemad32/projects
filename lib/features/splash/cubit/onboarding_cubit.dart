import 'package:flutter_bloc/flutter_bloc.dart';
import 'onboarding_state.dart';
import 'package:flutter/material.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit() : super(OnboardingInitialState());

  static OnboardingCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  PageController controller = PageController();

  void changePage(int index) {
    currentIndex = index;
    emit(OnboardingChangePageState());
  }

  void nextPage() {
    if (currentIndex < 2) {
      controller.nextPage(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
      );
    }
  }
  void previousPage() {
    if (currentIndex > 0) {
      controller.previousPage(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
      );
    }
  }
  void skip() {
    controller.animateToPage(2,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
    );
  }
}
