import 'package:flutter/material.dart';

class OnboardingStepTwo extends StatelessWidget {
  const OnboardingStepTwo({
    super.key,
    required this.onStart,
    required this.isLoading,
  });

  final VoidCallback onStart;
  final bool isLoading;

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
            Icons.auto_awesome_rounded,
            size: 96,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: 32),
          Text(
            'Преимущества',
            style: textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          const _BenefitItem(
            icon: Icons.speed_rounded,
            title: 'Быстрый старт',
            description: 'Начните работу за пару секунд',
          ),
          const SizedBox(height: 16),
          const _BenefitItem(
            icon: Icons.security_rounded,
            title: 'Надёжность',
            description: 'Ваши данные всегда под защитой',
          ),
          const SizedBox(height: 16),
          const _BenefitItem(
            icon: Icons.palette_rounded,
            title: 'Современный UI',
            description: 'Material 3 и адаптивная вёрстка',
          ),
          const Spacer(flex: 3),
          FilledButton(
            onPressed: isLoading ? null : onStart,
            child: isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('Начать'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _BenefitItem extends StatelessWidget {
  const _BenefitItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: theme.colorScheme.onPrimaryContainer),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                description,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
