import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Signed in or not. The router listens to this for its guard.
class AuthNotifier extends Notifier<bool> {
  @override
  bool build() => false; // start signed out, so the guard shows first

  void signIn() => state = true;

  void signOut() => state = false;
}

final authProvider = NotifierProvider<AuthNotifier, bool>(AuthNotifier.new);
