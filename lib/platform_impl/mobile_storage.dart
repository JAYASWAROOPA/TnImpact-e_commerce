/// Concrete implementation for Mobile (Android/iOS) using shared_preferences.
/// We are stubbing this out since we haven't added the package yet, 
/// but this is where the platform-specific code goes.
import '../platform/storage_service.dart';

class MobileStorageService implements IStorageService {
  // In a real app, you would use:
  // final SharedPreferences _prefs;

  @override
  Future<void> setString(String key, String value) async {
    // await _prefs.setString(key, value);
    print('Mobile Storage: Saving $key');
  }

  @override
  Future<String?> getString(String key) async {
    // return _prefs.getString(key);
    print('Mobile Storage: Getting $key');
    return null;
  }

  @override
  Future<void> remove(String key) async {
    // await _prefs.remove(key);
    print('Mobile Storage: Removing $key');
  }

  @override
  Future<void> clear() async {
    // await _prefs.clear();
    print('Mobile Storage: Clearing');
  }
}
