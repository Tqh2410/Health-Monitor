import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/auth_controller.dart';
import '../controllers/dashboard_controller.dart';
import '../utils/app_routes.dart';
import 'widgets/ui_components.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final auth = context.read<AuthController>();
    final userId = auth.currentUser?.uid;
    if (userId != null) {
      context.read<DashboardController>().loadSummary(userId);
    }
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Chào buổi sáng';
    if (hour < 18) return 'Chào buổi chiều';
    return 'Chào buổi tối';
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.read<AuthController>();
    final name = auth.currentUser?.displayName ??
      auth.currentUser?.email?.split('@').first ??
      'Bạn';

    return Scaffold(
      body: Consumer<DashboardController>(
        builder: (context, controller, _) {
          return Stack(
            children: [
              Positioned(
                right: -60,
                top: -60,
                child: Container(
                  width: 220,
                  height: 220,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Color(0xFF2DCE89), Color(0xFF00C2FF)],
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    Text('Tổng quan sức khỏe',
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(color: Colors.white70)),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                              Text(_greeting(),
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall
                                    ?.copyWith(color: Colors.white70)),
                            Text(name,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(fontWeight: FontWeight.w700)),
                          ],
                        ),
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: const Color(0xFF1C222B),
                          child: Text(
                            name.substring(0, 1).toUpperCase(),
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    AppCard(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF2DCE89), Color(0xFF00C2FF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hôm nay',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(color: Colors.white70)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _MetricItem(
                                  label: 'Số bước',
                                  value: controller.stepsToday.toString(),
                                  unit: 'bước',
                                ),
                              ),
                              Expanded(
                                child: _MetricItem(
                                  label: 'Calories',
                                  value: controller.caloriesOut.toStringAsFixed(0),
                                  unit: 'kcal',
                                ),
                              ),
                              Expanded(
                                child: _MetricItem(
                                  label: 'Nhịp tim',
                                  value: '72',
                                  unit: 'bpm',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: AppCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Vận động hôm nay',
                                    style: Theme.of(context).textTheme.bodySmall),
                                const SizedBox(height: 6),
                                Text('45 phút',
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppCard(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Calo nạp',
                                    style: Theme.of(context).textTheme.bodySmall),
                                const SizedBox(height: 6),
                                Text(
                                  controller.caloriesIn.toStringAsFixed(0),
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    SectionHeader(
                      title: 'Thống kê tổng',
                      action: TextButton(
                        onPressed: () => Navigator.pushNamed(
                          context,
                          AppRoutes.analytics,
                        ),
                        child: const Text('Xem chi tiết'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    AppCard(
                      child: Column(
                        children: [
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.directions_walk_outlined),
                            title: const Text('Tổng vận động'),
                            trailing: Text('${controller.stepsToday} bước'),
                          ),
                          const Divider(height: 1),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.local_fire_department_outlined),
                            title: const Text('Tổng calo'),
                            trailing: Text('${controller.caloriesOut.toStringAsFixed(0)} kcal'),
                          ),
                          const Divider(height: 1),
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.nights_stay_outlined),
                            title: const Text('Thời gian ngủ'),
                            trailing: Text('${controller.sleepHours.toStringAsFixed(1)} h'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    SectionHeader(title: 'Biểu đồ tổng quan'),
                    const SizedBox(height: 12),
                    AppCard(
                      child: SizedBox(
                        height: 200,
                        child: LineChart(
                          LineChartData(
                            lineBarsData: [
                              LineChartBarData(
                                spots: const [
                                  FlSpot(0, 3),
                                  FlSpot(1, 4.5),
                                  FlSpot(2, 3.8),
                                  FlSpot(3, 5.2),
                                  FlSpot(4, 4.8),
                                  FlSpot(5, 6.2),
                                  FlSpot(6, 5.6),
                                ],
                                isCurved: true,
                                color: const Color(0xFF2DCE89),
                                barWidth: 3,
                                belowBarData: BarAreaData(
                                  show: true,
                                  gradient: const LinearGradient(
                                    colors: [Color(0x332DCE89), Color(0x002DCE89)],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                                dotData: const FlDotData(show: false),
                              ),
                            ],
                            gridData: const FlGridData(show: false),
                            titlesData: const FlTitlesData(show: false),
                            borderData: FlBorderData(show: false),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SectionHeader(title: 'Hành động nhanh'),
                    const SizedBox(height: 12),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 80),
                      child: QuickActionButton(
                        label: 'Thêm hoạt động',
                        icon: Icons.add_circle_outline,
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.activity),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 160),
                      child: QuickActionButton(
                        label: 'Quét món ăn',
                        icon: Icons.camera_alt_outlined,
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.food),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 240),
                      child: QuickActionButton(
                        label: 'Cá nhân',
                        icon: Icons.person_outline,
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.profile),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _MetricItem extends StatelessWidget {
  const _MetricItem({
    required this.label,
    required this.value,
    required this.unit,
  });

  final String label;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70)),
        const SizedBox(height: 6),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w700, color: Colors.white),
        ),
        Text(unit, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white70)),
      ],
    );
  }
}
