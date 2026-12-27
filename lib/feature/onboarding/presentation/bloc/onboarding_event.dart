abstract class OnboardingEvent {
  const OnboardingEvent();
}

class OnboardingPageChangedEvent extends OnboardingEvent {
  final int index;

  const OnboardingPageChangedEvent(this.index);
}

class OnboardingNextPressedEvent extends OnboardingEvent {
  const OnboardingNextPressedEvent();
}

class OnboardingSkipPressedEvent extends OnboardingEvent {
  const OnboardingSkipPressedEvent();
}
