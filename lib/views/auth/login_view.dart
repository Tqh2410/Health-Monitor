import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/auth_controller.dart';
import '../../utils/app_routes.dart';
import '../../utils/validators.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Future<void> _handleLogin(AuthController controller) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    await controller.signIn(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );
    if (controller.error == null && mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthController>(
      builder: (context, controller, _) {
        return Scaffold(
          appBar: AppBar(title: const Text('Login')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Email'),
                    validator: Validators.email,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(labelText: 'Password'),
                    validator: Validators.password,
                  ),
                  const SizedBox(height: 20),
                  if (controller.error != null)
                    Text(controller.error!, style: const TextStyle(color: Colors.red)),
                  ElevatedButton(
                    onPressed: controller.isLoading
                        ? null
                        : () => _handleLogin(controller),
                    child: controller.isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Login'),
                  ),
                  TextButton(
                    onPressed: controller.isLoading
                        ? null
                        : () async {
                            await controller.signInWithGoogle();
                            if (controller.error == null && mounted) {
                              Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
                            }
                          },
                    child: const Text('Sign in with Google'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.register),
                    child: const Text('Create account'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
