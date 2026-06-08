import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../subscription/domain/entities/subscription_plan.dart';
import '../../../subscription/domain/repositories/subscription_repository.dart';
import 'paywall_state.dart';

class PaywallCubit extends Cubit<PaywallState> {
  PaywallCubit(this._subscriptionRepository)
      : super(const PaywallState.initial());

  final SubscriptionRepository _subscriptionRepository;

  void selectPlan(SubscriptionPlan plan) {
    emit(state.copyWith(selectedPlan: plan, status: PaywallStatus.initial));
  }

  Future<void> purchase() async {
    emit(state.copyWith(status: PaywallStatus.loading));

    try {
      await Future<void>.delayed(const Duration(milliseconds: 800));
      await _subscriptionRepository.activateSubscription();
      emit(state.copyWith(status: PaywallStatus.success));
    } catch (_) {
      emit(
        state.copyWith(
          status: PaywallStatus.error,
          errorMessage: 'Не удалось оформить подписку. Попробуйте снова.',
        ),
      );
    }
  }
}
