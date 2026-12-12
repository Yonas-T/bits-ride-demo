import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme.dart';
import 'auth_notifier.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tt = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.local_taxi, size: 64),
                const SizedBox(height: AppSpacing.m),
                Text('Ride', style: tt.headlineMedium),
                const SizedBox(height: AppSpacing.s),
                const Text('Sign in to book a ride.'),
                const SizedBox(height: AppSpacing.l),
                // No navigation code here: the router's redirect
                // sees the new auth state and moves us on.
                FilledButton(
                  onPressed: () => ref.read(authProvider.notifier).signIn(),
                  child: const Text('Sign in'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
