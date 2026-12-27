import 'package:equatable/equatable.dart';

abstract class OnboardingState extends Equatable {
  final int currentIndex;

  const OnboardingState(this.currentIndex);

  @override
  List<Object> get props => [currentIndex];
}

class OnboardingInitial extends OnboardingState {
  const OnboardingInitial() : super(0);
}

class OnboardingPageChanged extends OnboardingState {
  const OnboardingPageChanged(super.currentIndex);
}

class OnboardingCompleted extends OnboardingState {
  const OnboardingCompleted(super.currentIndex);
}
