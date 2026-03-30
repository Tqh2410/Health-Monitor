import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/auth_controller.dart';
import '../controllers/food_controller.dart';
import '../utils/app_constants.dart';
import 'widgets/ui_components.dart';

class FoodView extends StatefulWidget {
  const FoodView({super.key});

  @override
  State<FoodView> createState() => _FoodViewState();
}

class _FoodViewState extends State<FoodView> {
  final _nameController = TextEditingController();
  final _calController = TextEditingController();
  String? _aiResult;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final controller = context.read<FoodController>();
    controller.configureAi('REPLACE_WITH_API_KEY');
    final userId = context.read<AuthController>().currentUser?.uid;
    if (userId != null) {
      controller.loadFoods(userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final userId = context.read<AuthController>().currentUser?.uid ?? 'unknown';

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Nutrition'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Log'),
              Tab(text: 'AI Camera'),
            ],
          ),
        ),
        body: Consumer<FoodController>(
          builder: (context, controller, _) {
            return TabBarView(
              children: [
                ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    SectionHeader(title: 'Add meal'),
                    const SizedBox(height: 12),
                    AppCard(
                      child: Column(
                        children: [
                          TextField(
                            controller: _nameController,
                            decoration: const InputDecoration(labelText: 'Food name'),
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _calController,
                            decoration: const InputDecoration(labelText: 'Calories'),
                            keyboardType: TextInputType.number,
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () async {
                                    final name = _nameController.text.trim();
                                    final calories = double.tryParse(_calController.text) ?? 0;
                                    await controller.addFood(
                                      userId: userId,
                                      name: name,
                                      calories: calories,
                                    );
                                    _nameController.clear();
                                    _calController.clear();
                                  },
                                  child: const Text('Save meal'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              OutlinedButton.icon(
                                onPressed: () async {
                                  final text = await controller.captureVoiceNotes();
                                  setState(() => _nameController.text = text);
                                },
                                icon: const Icon(Icons.mic_none),
                                label: const Text('Voice'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SectionHeader(title: 'Meals today'),
                    const SizedBox(height: 12),
                    if (controller.foods.isEmpty)
                      AppCard(
                        child: Column(
                          children: const [
                            Icon(Icons.restaurant, size: 36, color: Colors.grey),
                            SizedBox(height: 8),
                            Text('No meals logged yet'),
                          ],
                        ),
                      ),
                    ...controller.foods.asMap().entries.map(
                          (entry) => FadeSlideIn(
                            delay: Duration(milliseconds: 60 * entry.key),
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: AppCard(
                                child: ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE3F2FD),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: const Icon(Icons.local_dining),
                                  ),
                                  title: Text(entry.value.name),
                                  subtitle: Text(
                                    '${entry.value.calories.toStringAsFixed(0)} kcal',
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                  ],
                ),
                Stack(
                  children: [
                    Container(
                      margin: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF0FA3B1), Color(0xFF5BC0BE)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.camera_alt_outlined, color: Colors.white, size: 48),
                            SizedBox(height: 8),
                            Text(
                              'Align your meal inside the frame',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 28,
                      child: Column(
                        children: [
                          if (kIsWeb)
                            const Padding(
                              padding: EdgeInsets.only(bottom: 12),
                              child: Text('Camera capture is limited on web'),
                            ),
                          AppCard(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                            child: Column(
                              children: [
                                ElevatedButton.icon(
                                  onPressed: controller.isBusy
                                      ? null
                                      : () async {
                                          try {
                                            final result = await controller.captureAndRecognize();
                                            setState(() => _aiResult = result.toString());
                                          } catch (err) {
                                            setState(() => _aiResult = err.toString());
                                          }
                                        },
                                  icon: const Icon(Icons.camera),
                                  label: const Text('Capture & analyze'),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Endpoint: ${AppConstants.apiBaseUrl}${AppConstants.foodRecognitionEndpoint}',
                                  style: Theme.of(context).textTheme.bodySmall,
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_aiResult != null)
                      Positioned(
                        left: 20,
                        right: 20,
                        bottom: 130,
                        child: AppCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Result',
                                  style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 6),
                              Text(_aiResult!, maxLines: 4, overflow: TextOverflow.ellipsis),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
