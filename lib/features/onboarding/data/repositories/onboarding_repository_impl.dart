import '../../../../core/services/local_storage_service.dart';
import '../../domain/repositories/onboarding_repository.dart';

class OnboardingRepositoryImpl implements OnboardingRepository {
  OnboardingRepositoryImpl(this._localStorage);

  final LocalStorageService _localStorage;

  @override
  Future<void> completeOnboarding() {
    return _localStorage.setOnboardingCompleted(true);
  }
}
