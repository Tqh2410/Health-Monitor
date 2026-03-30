import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/auth_controller.dart';
import 'widgets/ui_components.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthController>();
    final user = auth.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          AppCard(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFFE0F2F1),
                  child: Text(
                    (user?.displayName ?? user?.email ?? 'U')
                        .substring(0, 1)
                        .toUpperCase(),
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(height: 12),
                Text(user?.displayName ?? 'Health Explorer',
                    style: Theme.of(context).textTheme.titleLarge),
                Text(user?.email ?? 'No email'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionHeader(title: 'Personal info'),
          const SizedBox(height: 8),
          AppCard(
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.person_outline),
                  title: Text('Age'),
                  trailing: Text('28'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.monitor_weight_outlined),
                  title: Text('Weight'),
                  trailing: Text('68 kg'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.height),
                  title: Text('Height'),
                  trailing: Text('172 cm'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SectionHeader(title: 'Settings'),
          const SizedBox(height: 8),
          AppCard(
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.lock_outline),
                  title: Text('Privacy'),
                  trailing: Icon(Icons.chevron_right),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.notifications_none),
                  title: Text('Notifications'),
                  trailing: Icon(Icons.chevron_right),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.settings_outlined),
                  title: Text('Preferences'),
                  trailing: Icon(Icons.chevron_right),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
