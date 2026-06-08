import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/local_storage_service.dart';
import '../../domain/repositories/subscription_repository.dart';
import 'app_launch_state.dart';

class AppLaunchCubit extends Cubit<AppLaunchState> {
  AppLaunchCubit({
    required LocalStorageService localStorage,
    required SubscriptionRepository subscriptionRepository,
  })  : _localStorage = localStorage,
        _subscriptionRepository = subscriptionRepository,
        super(const AppLaunchState.initial());

  final LocalStorageService _localStorage;
  final SubscriptionRepository _subscriptionRepository;

  Future<void> checkLaunchState() async {
    emit(const AppLaunchState.initial());

    try {
      final onboardingCompleted = await _localStorage.getOnboardingCompleted();

      if (!onboardingCompleted) {
        emit(const AppLaunchState.onboardingRequired());
        return;
      }

      final subscriptionActive =
          await _subscriptionRepository.isSubscriptionActive();

      if (!subscriptionActive) {
        emit(const AppLaunchState.subscriptionRequired());
        return;
      }

      emit(const AppLaunchState.authorized());
    } on LocalStorageException catch (e) {
      debugPrint('Storage error: ${e.message}, cause: ${e.cause}');
      emit(const AppLaunchState.onboardingRequired());
    } catch (e) {
      debugPrint('Unknown error: $e');
      emit(const AppLaunchState.onboardingRequired());
    }
  }

  void markOnboardingCompleted() {
    emit(const AppLaunchState.subscriptionRequired());
  }

  void markSubscriptionActive() {
    emit(const AppLaunchState.authorized());
  }

  void markSubscriptionInactive() {
    emit(const AppLaunchState.subscriptionRequired());
  }

  void markOnboardingRequired() {
    emit(const AppLaunchState.onboardingRequired());
  }
}
