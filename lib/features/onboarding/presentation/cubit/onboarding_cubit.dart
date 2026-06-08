import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/local_storage_service.dart';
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
    } on LocalStorageException catch (e) {
      debugPrint('Storage error: ${e.message}, cause: ${e.cause}');
      emit(state.copyWith(isLoading: false, hasError: true));
    } catch (e) {
      debugPrint('Unknown error: $e');
      emit(state.copyWith(isLoading: false, hasError: true));
    }
  }
}
