import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/home/data/repositories/home_repository_impl.dart';
import '../../features/home/data/repositories/session_repository_impl.dart';
import '../../features/home/domain/repositories/home_repository.dart';
import '../../features/home/domain/repositories/session_repository.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';
import '../../features/onboarding/data/repositories/onboarding_repository_impl.dart';
import '../../features/onboarding/domain/repositories/onboarding_repository.dart';
import '../../features/onboarding/presentation/cubit/onboarding_cubit.dart';
import '../../features/paywall/presentation/cubit/paywall_cubit.dart';
import '../../features/subscription/data/repositories/subscription_repository_impl.dart';
import '../../features/subscription/domain/repositories/subscription_repository.dart';
import '../../features/subscription/presentation/cubit/app_launch_cubit.dart';
import '../router/app_router.dart';
import '../services/local_storage_service.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();

  getIt
    ..registerSingleton<SharedPreferences>(sharedPreferences)
    ..registerLazySingleton<LocalStorageService>(
      () => LocalStorageService(getIt<SharedPreferences>()),
    )
    ..registerLazySingleton<OnboardingRepository>(
      () => OnboardingRepositoryImpl(getIt<LocalStorageService>()),
    )
    ..registerLazySingleton<SubscriptionRepository>(
      () => SubscriptionRepositoryImpl(getIt<LocalStorageService>()),
    )
    ..registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(),
    )
    ..registerLazySingleton<SessionRepository>(
      () => SessionRepositoryImpl(getIt<LocalStorageService>()),
    )
    ..registerLazySingleton<AppLaunchCubit>(
      () => AppLaunchCubit(
        localStorage: getIt<LocalStorageService>(),
        subscriptionRepository: getIt<SubscriptionRepository>(),
      ),
    )
    ..registerLazySingleton<GoRouter>(
      () => createAppRouter(getIt<AppLaunchCubit>()),
    )
    ..registerFactory<OnboardingCubit>(
      () => OnboardingCubit(getIt<OnboardingRepository>()),
    )
    ..registerFactory<PaywallCubit>(
      () => PaywallCubit(getIt<SubscriptionRepository>()),
    )
    ..registerFactory<HomeCubit>(
      () => HomeCubit(
        homeRepository: getIt<HomeRepository>(),
        subscriptionRepository: getIt<SubscriptionRepository>(),
        sessionRepository: getIt<SessionRepository>(),
      ),
    );
}
