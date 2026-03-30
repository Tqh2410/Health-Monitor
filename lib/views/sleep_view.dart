import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/auth_controller.dart';
import '../controllers/sleep_controller.dart';
import 'widgets/ui_components.dart';

class SleepView extends StatefulWidget {
  const SleepView({super.key});

  @override
  State<SleepView> createState() => _SleepViewState();
}

class _SleepViewState extends State<SleepView> {
  DateTime? _start;
  DateTime? _end;
  int _quality = 7;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final userId = context.read<AuthController>().currentUser?.uid;
    if (userId != null) {
      context.read<SleepController>().loadSleeps(userId);
    }
  }

  Future<void> _pickStart() async {
    final now = DateTime.now();
    setState(() => _start = DateTime(now.year, now.month, now.day - 1, 23, 0));
  }

  Future<void> _pickEnd() async {
    final now = DateTime.now();
    setState(() => _end = DateTime(now.year, now.month, now.day, 7, 0));
  }

  @override
  Widget build(BuildContext context) {
    final userId = context.read<AuthController>().currentUser?.uid ?? 'unknown';

    return Scaffold(
      appBar: AppBar(title: const Text('Sleep')),
      body: Consumer<SleepController>(
        builder: (context, controller, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              SectionHeader(title: 'Sleep overview'),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Last night', style: Theme.of(context).textTheme.titleSmall),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 140,
                      child: CustomPaint(
                        painter: _SleepWavePainter(),
                        child: Container(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: AppCard(
                            color: const Color(0xFFE8F3FF),
                            child: Column(
                              children: const [
                                Text('Total sleep'),
                                SizedBox(height: 6),
                                Text('7h 20m',
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppCard(
                            color: const Color(0xFFF0F7F4),
                            child: Column(
                              children: const [
                                Text('Quality'),
                                SizedBox(height: 6),
                                Text('Good',
                                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SectionHeader(title: 'Log sleep'),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _pickStart,
                            child: Text(_start == null ? 'Bed time' : _start.toString()),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _pickEnd,
                            child: Text(_end == null ? 'Wake time' : _end.toString()),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Text('Quality'),
                        Expanded(
                          child: Slider(
                            value: _quality.toDouble(),
                            min: 1,
                            max: 10,
                            divisions: 9,
                            label: '$_quality',
                            onChanged: (value) => setState(() => _quality = value.toInt()),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    PrimaryButton(
                      label: 'Save sleep',
                      icon: Icons.nights_stay_outlined,
                      onPressed: () async {
                        if (_start == null || _end == null) return;
                        await controller.logSleep(
                          userId: userId,
                          start: _start!,
                          end: _end!,
                          quality: _quality,
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SectionHeader(title: 'History'),
              const SizedBox(height: 12),
              ...controller.sleeps.asMap().entries.map(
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
                                color: const Color(0xFFEDE7F6),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(Icons.nights_stay_outlined),
                            ),
                            title: Text('Quality ${entry.value.qualityScore}/10'),
                            subtitle: Text(
                              '${entry.value.sleepStart} -> ${entry.value.sleepEnd}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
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

class _SleepWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFB8D8F5)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height * 0.6);
    path.quadraticBezierTo(size.width * 0.25, size.height * 0.4,
        size.width * 0.5, size.height * 0.55);
    path.quadraticBezierTo(size.width * 0.75, size.height * 0.7,
        size.width, size.height * 0.45);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
