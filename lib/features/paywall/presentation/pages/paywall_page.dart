import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/injection.dart';
import '../../../subscription/presentation/cubit/app_launch_cubit.dart';
import '../../domain/constants/subscription_plans.dart';
import '../cubit/paywall_cubit.dart';
import '../cubit/paywall_state.dart';
import '../widgets/plan_card.dart';

class PaywallPage extends StatelessWidget {
  const PaywallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PaywallCubit>(),
      child: const _PaywallView(),
    );
  }
}

class _PaywallView extends StatelessWidget {
  const _PaywallView();

  @override
  Widget build(BuildContext context) {
    return BlocListener<PaywallCubit, PaywallState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == PaywallStatus.success) {
          getIt<AppLaunchCubit>().markSubscriptionActive();
          context.go('/home');
        }

        if (state.status == PaywallStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage ?? 'Ошибка покупки')),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth > 600;

              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isWide ? 480 : 600),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      children: [
                        const Spacer(),
                        Icon(
                          Icons.workspace_premium_rounded,
                          size: 72,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Получите полный доступ',
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Разблокируйте все возможности приложения',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),
                        BlocBuilder<PaywallCubit, PaywallState>(
                          buildWhen: (previous, current) =>
                              previous.selectedPlan != current.selectedPlan,
                          builder: (context, state) {
                            return Column(
                              children: SubscriptionPlans.all
                                  .map(
                                    (plan) => Padding(
                                      padding:
                                          const EdgeInsets.only(bottom: 12),
                                      child: PlanCard(
                                        plan: plan,
                                        isSelected:
                                            state.selectedPlan.id == plan.id,
                                        onTap: () => context
                                            .read<PaywallCubit>()
                                            .selectPlan(plan),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            );
                          },
                        ),
                        const Spacer(),
                        BlocBuilder<PaywallCubit, PaywallState>(
                          buildWhen: (previous, current) =>
                              previous.status != current.status,
                          builder: (context, state) {
                            final isLoading =
                                state.status == PaywallStatus.loading;

                            return FilledButton(
                              onPressed: isLoading
                                  ? null
                                  : () => context
                                      .read<PaywallCubit>()
                                      .purchase(),
                              child: isLoading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text('Продолжить'),
                            );
                          },
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
