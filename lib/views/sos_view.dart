import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/auth_controller.dart';
import '../controllers/sos_controller.dart';

class SosView extends StatefulWidget {
  const SosView({super.key});

  @override
  State<SosView> createState() => _SosViewState();
}

class _SosViewState extends State<SosView> {
  final _messageController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final userId = context.read<AuthController>().currentUser?.uid ?? 'unknown';

    return Scaffold(
      appBar: AppBar(title: const Text('SOS')),
      body: Consumer<SosController>(
        builder: (context, controller, _) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _messageController,
                  decoration: const InputDecoration(labelText: 'Message (optional)'),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: controller.isSending
                      ? null
                      : () => controller.sendSos(
                            userId: userId,
                            message: _messageController.text.trim(),
                          ),
                  icon: const Icon(Icons.warning),
                  label: controller.isSending
                      ? const Text('Sending...')
                      : const Text('Send SOS'),
                ),
                if (controller.lastStatus != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(controller.lastStatus!),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
