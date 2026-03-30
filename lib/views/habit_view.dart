import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/auth_controller.dart';
import '../controllers/habit_controller.dart';

class HabitView extends StatefulWidget {
  const HabitView({super.key});

  @override
  State<HabitView> createState() => _HabitViewState();
}

class _HabitViewState extends State<HabitView> {
  final _titleController = TextEditingController();
  final _targetController = TextEditingController(text: '1');

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final userId = context.read<AuthController>().currentUser?.uid;
    if (userId != null) {
      context.read<HabitController>().loadHabits(userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userId = context.read<AuthController>().currentUser?.uid ?? 'unknown';

    return Scaffold(
      appBar: AppBar(title: const Text('Habits')),
      body: Consumer<HabitController>(
        builder: (context, controller, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'Habit title'),
              ),
              TextField(
                controller: _targetController,
                decoration: const InputDecoration(labelText: 'Target per day'),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: () async {
                  final title = _titleController.text.trim();
                  final target = int.tryParse(_targetController.text) ?? 1;
                  await controller.createHabit(
                    userId: userId,
                    title: title,
                    targetPerDay: target,
                  );
                  _titleController.clear();
                },
                child: const Text('Add habit'),
              ),
              const SizedBox(height: 12),
              ...controller.habits.map(
                (habit) => ListTile(
                  title: Text(habit.title),
                  subtitle: Text('Streak: ${habit.currentStreak} days'),
                  trailing: IconButton(
                    icon: const Icon(Icons.check_circle),
                    onPressed: () => controller.incrementStreak(habit),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
