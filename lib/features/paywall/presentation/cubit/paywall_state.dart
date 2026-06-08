import 'package:equatable/equatable.dart';

import '../../../subscription/domain/entities/subscription_plan.dart';
import '../../domain/constants/subscription_plans.dart';

enum PaywallStatus {
  initial,
  loading,
  success,
  error,
}

class PaywallState extends Equatable {
  const PaywallState({
    this.status = PaywallStatus.initial,
    this.selectedPlan = SubscriptionPlans.defaultPlan,
    this.errorMessage,
  });

  const PaywallState.initial() : this();

  final PaywallStatus status;
  final SubscriptionPlan selectedPlan;
  final String? errorMessage;

  PaywallState copyWith({
    PaywallStatus? status,
    SubscriptionPlan? selectedPlan,
    String? errorMessage,
  }) {
    return PaywallState(
      status: status ?? this.status,
      selectedPlan: selectedPlan ?? this.selectedPlan,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, selectedPlan, errorMessage];
}
