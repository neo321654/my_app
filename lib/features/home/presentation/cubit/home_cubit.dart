import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../subscription/domain/repositories/subscription_repository.dart';
import '../../domain/repositories/home_repository.dart';
import '../../domain/repositories/session_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required HomeRepository homeRepository,
    required SubscriptionRepository subscriptionRepository,
    required SessionRepository sessionRepository,
  })  : _homeRepository = homeRepository,
        _subscriptionRepository = subscriptionRepository,
        _sessionRepository = sessionRepository,
        super(const HomeState.initial()) {
    _loadItems();
  }

  final HomeRepository _homeRepository;
  final SubscriptionRepository _subscriptionRepository;
  final SessionRepository _sessionRepository;

  void _loadItems() {
    final items = _homeRepository.getItems();
    emit(HomeState.loaded(items));
  }

  Future<void> resetSubscription() async {
    emit(state.copyWith(isResetting: true, hasError: false));

    try {
      await _subscriptionRepository.deactivateSubscription();
      emit(state.copyWith(isResetting: false, isSubscriptionReset: true));
    } catch (_) {
      emit(
        state.copyWith(
          isResetting: false,
          hasError: true,
          errorMessage: 'Не удалось сбросить подписку',
        ),
      );
    }
  }

  Future<void> exit() async {
    emit(state.copyWith(isExiting: true, hasError: false));

    try {
      await _sessionRepository.clearAll();
      emit(state.copyWith(isExiting: false, isSessionCleared: true));
    } catch (_) {
      emit(
        state.copyWith(
          isExiting: false,
          hasError: true,
          errorMessage: 'Не удалось выйти из приложения',
        ),
      );
    }
  }
}
