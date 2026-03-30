import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/activity_controller.dart';
import '../controllers/auth_controller.dart';
import 'widgets/ui_components.dart';

class ActivityView extends StatefulWidget {
  const ActivityView({super.key});

  @override
  State<ActivityView> createState() => _ActivityViewState();
}

class _ActivityViewState extends State<ActivityView> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final userId = context.read<AuthController>().currentUser?.uid;
    if (userId != null) {
      context.read<ActivityController>().loadActivities(userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final activityController = context.read<ActivityController>();
    final userId = context.read<AuthController>().currentUser?.uid ?? 'unknown';

    return Scaffold(
      appBar: AppBar(title: const Text('Tracking')),
      body: Consumer<ActivityController>(
        builder: (context, controller, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              SectionHeader(
                title: 'Live tracking',
                action: TextButton(
                  onPressed: controller.captureDistanceSample,
                  child: const Text('Sample GPS'),
                ),
              ),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Steps today',
                        style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 8),
                    Text(
                      controller.currentSteps.toString(),
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    Text('Distance ${controller.currentDistance.toStringAsFixed(2)} m'),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: controller.startStepTracking,
                          child: const Text('Start'),
                        ),
                        const SizedBox(width: 12),
                        OutlinedButton(
                          onPressed: controller.stopStepTracking,
                          child: const Text('Stop'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: 'Save activity snapshot',
                icon: Icons.add_task,
                onPressed: () async {
                  final now = DateTime.now();
                  await activityController.logActivity(
                    userId: userId,
                    type: 'walk',
                    start: now.subtract(const Duration(minutes: 30)),
                    end: now,
                    steps: controller.currentSteps,
                    distanceMeters: controller.currentDistance,
                    caloriesBurned: 120,
                  );
                },
              ),
              const SizedBox(height: 20),
              SectionHeader(title: 'Recent activities'),
              const SizedBox(height: 12),
              if (controller.activities.isEmpty)
                AppCard(
                  child: Column(
                    children: const [
                      Icon(Icons.directions_walk, size: 36, color: Colors.grey),
                      SizedBox(height: 8),
                      Text('No activities yet'),
                    ],
                  ),
                ),
              ...controller.activities.asMap().entries.map(
                    (entry) => FadeSlideIn(
                      delay: Duration(milliseconds: 60 * entry.key),
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: AppCard(
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE0F2F1),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: const Icon(Icons.directions_walk),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${entry.value.type.toUpperCase()} • ${entry.value.steps} steps',
                                      style: Theme.of(context).textTheme.titleSmall,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${entry.value.distanceMeters.toStringAsFixed(1)} m • ${entry.value.caloriesBurned.toStringAsFixed(0)} kcal',
                                      style: Theme.of(context).textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.chevron_right),
                            ],
                          ),
                        ),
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
