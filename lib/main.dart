import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'core/di/injection.dart';
import 'core/theme/app_theme.dart';
import 'features/subscription/presentation/cubit/app_launch_cubit.dart';
import 'features/subscription/presentation/cubit/app_launch_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    getIt<AppLaunchCubit>().checkLaunchState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: getIt<AppLaunchCubit>(),
      child: BlocBuilder<AppLaunchCubit, AppLaunchState>(
        builder: (context, state) {
          if (state.status == AppLaunchStatus.initial) {
            return MaterialApp(
              theme: AppTheme.light,
              debugShowCheckedModeBanner: false,
              home: const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              ),
            );
          }

          return MaterialApp.router(
            theme: AppTheme.light,
            debugShowCheckedModeBanner: false,
            routerConfig: getIt<GoRouter>(),
          );
        },
      ),
    );
  }
}
