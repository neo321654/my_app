import '../../../../core/services/local_storage_service.dart';
import '../../domain/repositories/session_repository.dart';

class SessionRepositoryImpl implements SessionRepository {
  SessionRepositoryImpl(this._localStorage);

  final LocalStorageService _localStorage;

  @override
  Future<void> clearAll() {
    return _localStorage.clearAllUserData();
  }
}
