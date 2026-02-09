import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

final authProvider =
    StateNotifierProvider<AuthNotifier, bool>((ref) {
  return AuthNotifier();
});

class AuthNotifier extends StateNotifier<bool> {
  AuthNotifier() : super(false) {
    _load();
  }

  Future<void> _load() async {
    final box = await Hive.openBox('auth');
    state = box.get('loggedIn', defaultValue: false);
  }

  Future<void> login() async {
    final box = await Hive.openBox('auth');
    await box.put('loggedIn', true);
    state = true;
  }
}