import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'auth_notifier.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: ListView(children: [
        const ListTile(
          leading: CircleAvatar(child: Icon(Icons.person)),
          title: Text('Selam Tesfaye'),
          subtitle: Text('BITS College student'),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.link),
          title: const Text('Open trip t2'),
          subtitle: const Text("context.go('/trips/t2')"),
          onTap: () => context.go('/trips/t2'),
        ),
        ListTile(
          leading: const Icon(Icons.logout),
          title: const Text('Sign out'),
          subtitle: const Text('The guard sends you to /login'),
          onTap: () => ref.read(authProvider.notifier).signOut(),
        ),
      ]),
    );
  }
}
