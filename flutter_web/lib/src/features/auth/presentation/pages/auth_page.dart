import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../app_routes.dart';
import '../../../../../injection_container.dart';
import '../controllers/auth_controller.dart';
import '../state/auth_state.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool isLogin = true;
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AuthController>(
      create: (_) => sl<AuthController>(),
      child: Consumer<AuthController>(
        builder: (context, ctrl, _) {
          final state = ctrl.state;

          return Scaffold(
            appBar: AppBar(title: const Text('Authentication')),
            body: Center(
              child: SizedBox(
                width: 400,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ToggleButtons(
                          isSelected: [isLogin, !isLogin],
                          onPressed: (i) {
                            setState(() => isLogin = i == 0);
                          },
                          children: const [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Text('Login'),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: Text('Register'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        TextField(
                          controller: emailCtrl,
                          decoration: const InputDecoration(labelText: 'Email'),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: passCtrl,
                          obscureText: true,
                          decoration: const InputDecoration(labelText: 'Password'),
                        ),
                        const SizedBox(height: 24),
                        if (state.status == AuthStatus.error &&
                            state.errorMessage != null)
                          Text(
                            state.errorMessage!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: state.status == AuthStatus.loading
                              ? null
                              : () async {
                                  final email = emailCtrl.text.trim();
                                  final pass = passCtrl.text;

                                  if (isLogin) {
                                    await ctrl.login(email, pass);
                                  } else {
                                    await ctrl.register(email, pass);
                                  }

                                  if (!mounted) return;
                                  if (ctrl.state.status ==
                                      AuthStatus.authenticated) {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      AppRoutes.dashboard,
                                    );
                                  }
                                },
                          child: Text(
                            state.status == AuthStatus.loading
                                ? 'Loading...'
                                : (isLogin ? 'Login' : 'Register'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
