import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/onboarding_repository.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  OnboardingCubit(this._repository) : super(const OnboardingState.initial());

  final OnboardingRepository _repository;

  void goToNextPage() {
    if (state.currentPage == 0) {
      emit(state.copyWith(currentPage: 1));
    }
  }

  Future<void> completeOnboarding() async {
    emit(state.copyWith(isLoading: true));

    try {
      await _repository.completeOnboarding();
      emit(state.copyWith(isLoading: false, isCompleted: true));
    } catch (_) {
      emit(state.copyWith(isLoading: false, hasError: true));
    }
  }
}
