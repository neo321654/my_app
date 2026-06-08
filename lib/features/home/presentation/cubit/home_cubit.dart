import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../subscription/domain/repositories/subscription_repository.dart';
import '../../domain/repositories/home_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({
    required HomeRepository homeRepository,
    required SubscriptionRepository subscriptionRepository,
  })  : _homeRepository = homeRepository,
        _subscriptionRepository = subscriptionRepository,
        super(const HomeState.initial()) {
    _loadItems();
  }

  final HomeRepository _homeRepository;
  final SubscriptionRepository _subscriptionRepository;

  void _loadItems() {
    final items = _homeRepository.getItems();
    emit(HomeState.loaded(items));
  }

  Future<void> resetSubscription() async {
    emit(state.copyWith(isResetting: true));

    try {
      await _subscriptionRepository.deactivateSubscription();
      emit(state.copyWith(isResetting: false, isSubscriptionReset: true));
    } catch (_) {
      emit(
        state.copyWith(
          isResetting: false,
          hasError: true,
        ),
      );
    }
  }
}
