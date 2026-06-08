import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/services/local_storage_service.dart';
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
    } on LocalStorageException catch (e) {
      debugPrint('Storage error: ${e.message}, cause: ${e.cause}');
      emit(
        state.copyWith(
          status: PaywallStatus.error,
          errorMessage: 'Не удалось оформить подписку. Попробуйте снова.',
        ),
      );
    } catch (e) {
      debugPrint('Unknown error: $e');
      emit(
        state.copyWith(
          status: PaywallStatus.error,
          errorMessage: 'Не удалось оформить подписку. Попробуйте снова.',
        ),
      );
    }
  }
}
