abstract class SubscriptionRepository {
  Future<bool> isSubscriptionActive();

  Future<void> activateSubscription();

  Future<void> deactivateSubscription();
}
