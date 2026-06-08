import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../subscription/presentation/cubit/app_launch_cubit.dart';
import '../cubit/onboarding_cubit.dart';
import '../cubit/onboarding_state.dart';
import '../widgets/onboarding_step_one.dart';
import '../widgets/onboarding_step_two.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<OnboardingCubit>(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatelessWidget {
  const _OnboardingView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<OnboardingCubit, OnboardingState>(
      listenWhen: (previous, current) =>
          previous.isCompleted != current.isCompleted ||
          previous.hasError != current.hasError,
      listener: (context, state) {
        if (state.isCompleted) {
          getIt<AppLaunchCubit>().markOnboardingCompleted();
          context.go('/paywall');
        }

        if (state.hasError) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Не удалось сохранить прогресс онбординга'),
            ),
          );
        }
      },
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          return Scaffold(
            body: SafeArea(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: state.currentPage == 0
                    ? OnboardingStepOne(
                        key: const ValueKey('step1'),
                        onContinue: () =>
                            context.read<OnboardingCubit>().goToNextPage(),
                      )
                    : OnboardingStepTwo(
                        key: const ValueKey('step2'),
                        isLoading: state.isLoading,
                        onStart: () =>
                            context.read<OnboardingCubit>().completeOnboarding(),
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}
