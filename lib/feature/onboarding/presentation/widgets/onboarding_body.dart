import 'package:academia_app/core/constants/storage_keys.dart';
import 'package:academia_app/core/services/local_storage_service/shared_preferences.dart';
import 'package:academia_app/feature/auth/presentation/sign_in_view.dart';
import 'package:academia_app/feature/onboarding/data/model/onboarding_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/onboarding_bloc.dart';
import '../bloc/onboarding_event.dart';
import '../bloc/onboarding_state.dart';
import 'onboarding_bottom_actions.dart';
import 'onboarding_indicator.dart';
import 'onboarding_page_item.dart';

class OnboardingBody extends StatelessWidget {
  const OnboardingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OnboardingBloc, OnboardingState>(
      listenWhen: (previous, current) =>
          current is OnboardingCompleted && previous is! OnboardingCompleted,

      listener: (context, state) async {
        if (state is OnboardingCompleted) {
          await PrefsManager().setBool(StorageKeys.onboardingSeen, true);

          if (!context.mounted) return;

          Navigator.of(context).pushReplacementNamed(SignInView.signInRoute);
        }
      },

      builder: (context, state) {
        final bloc = context.read<OnboardingBloc>();

        return Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: bloc.pageController,
                itemCount: onboardingList.length,
                onPageChanged: (index) {
                  bloc.add(OnboardingPageChangedEvent(index));
                },
                itemBuilder: (context, index) {
                  return OnboardingPageItem(model: onboardingList[index]);
                },
              ),
            ),
            OnboardingIndicator(
              count: onboardingList.length,
              currentIndex: state.currentIndex,
            ),
            const SizedBox(height: 40),
            OnboardingBottomActions(
              isLastPage: bloc.isLastPage,
              onSkip: () {
                bloc.add(const OnboardingSkipPressedEvent());
              },
              onNext: () {
                bloc.add(const OnboardingNextPressedEvent());
              },
            ),
          ],
        );
      },
    );
  }
}
