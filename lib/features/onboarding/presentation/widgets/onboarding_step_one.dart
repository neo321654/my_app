import 'package:flutter/material.dart';

class OnboardingStepOne extends StatelessWidget {
  const OnboardingStepOne({
    super.key,
    required this.onContinue,
  });

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const Spacer(flex: 2),
          Icon(
            Icons.rocket_launch_rounded,
            size: 120,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 32),
          Text(
            'Добро пожаловать',
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Text(
            'Простое и удобное приложение для ежедневных задач '
            'с современным дизайном и продуманной архитектурой.',
            style: textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const Spacer(flex: 3),
          FilledButton(
            onPressed: onContinue,
            child: const Text('Продолжить'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
