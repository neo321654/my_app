import '../../../subscription/domain/entities/subscription_plan.dart';

abstract final class SubscriptionPlans {
  static const monthly = SubscriptionPlan(
    id: 'monthly',
    title: 'Месяц',
    price: '\$4.99 / месяц',
    isPopular: false,
  );

  static const yearly = SubscriptionPlan(
    id: 'yearly',
    title: 'Год',
    price: '\$29.99 / год',
    isPopular: true,
  );

  static const List<SubscriptionPlan> all = [monthly, yearly];

  static const SubscriptionPlan defaultPlan = yearly;
}
