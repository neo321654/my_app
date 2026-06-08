import 'package:equatable/equatable.dart';

enum AppLaunchStatus {
  initial,
  onboardingRequired,
  subscriptionRequired,
  authorized,
}

class AppLaunchState extends Equatable {
  const AppLaunchState({required this.status});

  const AppLaunchState.initial()
      : status = AppLaunchStatus.initial;

  const AppLaunchState.onboardingRequired()
      : status = AppLaunchStatus.onboardingRequired;

  const AppLaunchState.subscriptionRequired()
      : status = AppLaunchStatus.subscriptionRequired;

  const AppLaunchState.authorized()
      : status = AppLaunchStatus.authorized;

  final AppLaunchStatus status;

  @override
  List<Object?> get props => [status];
}
