import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

// Key for the Hive box
const String kAuthBox = 'authBox';
const String kIsLoggedIn = 'isLoggedIn';

// Verify initialization state
final authStateProvider = StateNotifierProvider<AuthNotifier, bool>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<bool> {
  AuthNotifier() : super(false) {
    _init();
  }

  Future<void> _init() async {
    final box = await Hive.openBox(kAuthBox);
    state = box.get(kIsLoggedIn, defaultValue: false);
  }

  Future<void> login() async {
    final box = await Hive.openBox(kAuthBox);
    await box.put(kIsLoggedIn, true);
    state = true;
  }

  Future<void> logout() async {
    final box = await Hive.openBox(kAuthBox);
    await box.put(kIsLoggedIn, false);
    state = false;
  }
}
