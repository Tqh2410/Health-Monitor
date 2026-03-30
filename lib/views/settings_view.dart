import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/theme_controller.dart';
import '../services/notification_service.dart';
import 'widgets/ui_components.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SectionHeader(title: 'Giao diện'),
          const SizedBox(height: 12),
          AppCard(
            child: Consumer<ThemeController>(
              builder: (context, themeController, _) {
                return Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.dark_mode_outlined),
                      title: const Text('Chế độ giao diện'),
                      subtitle: const Text('Hệ thống / Sáng / Tối'),
                      trailing: DropdownButton<ThemeModeOption>(
                        value: themeController.mode,
                        onChanged: (value) {
                          if (value != null) {
                            themeController.setMode(value);
                          }
                        },
                        items: const [
                          DropdownMenuItem(
                            value: ThemeModeOption.system,
                            child: Text('Hệ thống'),
                          ),
                          DropdownMenuItem(
                            value: ThemeModeOption.light,
                            child: Text('Sáng'),
                          ),
                          DropdownMenuItem(
                            value: ThemeModeOption.dark,
                            child: Text('Tối'),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          SectionHeader(title: 'Nhắc nhở'),
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.local_drink_outlined),
                  title: const Text('Nhắc uống nước'),
                  subtitle: const Text('Mỗi ngày lúc 9:00'),
                  trailing: TextButton(
                    onPressed: () => NotificationService.scheduleDaily(
                      id: 101,
                      title: 'Hydrate',
                      body: 'Time to drink water',
                      hour: 9,
                      minute: 0,
                    ),
                    child: const Text('Bật'),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.fitness_center_outlined),
                  title: const Text('Nhắc tập luyện'),
                  subtitle: const Text('Mỗi ngày lúc 18:00'),
                  trailing: TextButton(
                    onPressed: () => NotificationService.scheduleDaily(
                      id: 102,
                      title: 'Workout',
                      body: 'Time to exercise',
                      hour: 18,
                      minute: 0,
                    ),
                    child: const Text('Bật'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SectionHeader(title: 'Hệ thống'),
          const SizedBox(height: 12),
          AppCard(
            child: ListTile(
              leading: const Icon(Icons.notifications_off_outlined),
              title: const Text('Xóa tất cả thông báo'),
              trailing: TextButton(
                onPressed: NotificationService.cancelAll,
                child: const Text('Xóa'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
