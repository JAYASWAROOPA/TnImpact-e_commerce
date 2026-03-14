/// Concrete implementation for Web using dart:html (or window.localStorage).
/// We are stubbing this out because flutter web handles shared_preferences anyway,
/// but this demonstrates the pattern.
import '../platform/storage_service.dart';

class WebStorageService implements IStorageService {
  @override
  Future<void> setString(String key, String value) async {
    // window.localStorage[key] = value;
    print('Web Storage: Saving $key');
  }

  @override
  Future<String?> getString(String key) async {
    // return window.localStorage[key];
    print('Web Storage: Getting $key');
    return null;
  }

  @override
  Future<void> remove(String key) async {
    // window.localStorage.remove(key);
    print('Web Storage: Removing $key');
  }

  @override
  Future<void> clear() async {
    // window.localStorage.clear();
    print('Web Storage: Clearing');
  }
}
