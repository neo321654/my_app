import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/paywall/presentation/pages/paywall_page.dart';
import '../../features/subscription/presentation/cubit/app_launch_cubit.dart';
import '../../features/subscription/presentation/cubit/app_launch_state.dart';

class AppLaunchNotifier extends ChangeNotifier {
  AppLaunchNotifier(this._cubit) {
    _subscription = _cubit.stream.listen((_) => notifyListeners());
  }

  final AppLaunchCubit _cubit;
  late final StreamSubscription<AppLaunchState> _subscription;

  AppLaunchState get state => _cubit.state;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

GoRouter createAppRouter(AppLaunchCubit appLaunchCubit) {
  final notifier = AppLaunchNotifier(appLaunchCubit);

  return GoRouter(
    initialLocation: '/onboarding',
    refreshListenable: notifier,
    redirect: (context, state) {
      final launchStatus = notifier.state.status;
      final location = state.matchedLocation;

      switch (launchStatus) {
        case AppLaunchStatus.initial:
          return null;
        case AppLaunchStatus.onboardingRequired:
          return location == '/onboarding' ? null : '/onboarding';
        case AppLaunchStatus.subscriptionRequired:
          return location == '/paywall' ? null : '/paywall';
        case AppLaunchStatus.authorized:
          return location == '/home' ? null : '/home';
      }
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/paywall',
        builder: (context, state) => const PaywallPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
}
