import '../../../../core/services/local_storage_service.dart';
import '../../domain/repositories/subscription_repository.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  SubscriptionRepositoryImpl(this._localStorage);

  final LocalStorageService _localStorage;

  @override
  Future<bool> isSubscriptionActive() {
    return _localStorage.getSubscriptionActive();
  }

  @override
  Future<void> activateSubscription() {
    return _localStorage.setSubscriptionActive(true);
  }

  @override
  Future<void> deactivateSubscription() {
    return _localStorage.clearSubscription();
  }
}
