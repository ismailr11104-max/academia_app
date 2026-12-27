import 'package:academia_app/feature/onboarding/data/model/onboarding_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'onboarding_event.dart';
import 'onboarding_state.dart';

class OnboardingBloc extends Bloc<OnboardingEvent, OnboardingState> {
  final PageController pageController = PageController();
  late bool _isCompleted = false;

  OnboardingBloc() : super(const OnboardingInitial()) {
    on<OnboardingPageChangedEvent>(_onPageChanged);
    on<OnboardingNextPressedEvent>(_onNextPressed);
    on<OnboardingSkipPressedEvent>(_onSkipPressed);
  }

  bool get isLastPage => state.currentIndex == onboardingList.length - 1;

  void _onPageChanged(
    OnboardingPageChangedEvent event,
    Emitter<OnboardingState> emit,
  ) {
    emit(OnboardingPageChanged(event.index));
  }

  void _onNextPressed(
    OnboardingNextPressedEvent event,
    Emitter<OnboardingState> emit,
  ) {
    if (_isCompleted) return;

    if (isLastPage) {
      _completeOnboarding(emit);
      return;
    }

    pageController.nextPage(
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _onSkipPressed(
    OnboardingSkipPressedEvent event,
    Emitter<OnboardingState> emit,
  ) {
    if (_isCompleted) return;
    _completeOnboarding(emit);
  }

  void _completeOnboarding(Emitter<OnboardingState> emit) {
    _isCompleted = true;
    emit(OnboardingCompleted(state.currentIndex));
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}
