import 'package:flutter/material.dart';

import '../../../../core/network/api_client.dart';

class ResetPasswordPage extends StatefulWidget {
  final ApiClient client;

  const ResetPasswordPage({super.key, required this.client});

  @override
  State<ResetPasswordPage> createState() => _ResetPasswordPageState();
}

class _ResetPasswordPageState extends State<ResetPasswordPage> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String? _accessToken;
  bool _submitting = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final uri = Uri.base;

    // Supabase อาจส่ง token ใน query หรือ fragment (#access_token=...)
    String? token = uri.queryParameters['access_token'];

    if (token == null || token.isEmpty) {
      if (uri.fragment.isNotEmpty) {
        final fragUri = Uri.parse('http://localhost/?${uri.fragment}');
        token = fragUri.queryParameters['access_token'];
      }
    }

    setState(() {
      _accessToken = token;
      if (_accessToken == null || _accessToken!.isEmpty) {
        _error = 'Missing or invalid reset token.';
      }
    });
  }

  Future<void> _submit() async {
    if (_accessToken == null || _accessToken!.isEmpty) return;
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      final password = _passwordController.text;
      await widget.client.postPublic<Map<String, dynamic>>(
        '/auth/reset-password',
        {
          'access_token': _accessToken,
          'new_password': password,
        },
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Password reset successful')),
      );
      Navigator.of(context).pop(); // กลับไปหน้า login/home
    } catch (e) {
      setState(() {
        _error = 'Failed to reset password: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _submitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final error = _error;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reset Password'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: error != null
                ? Text(error, style: const TextStyle(color: Colors.red))
                : Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Set a new password',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'New password',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _confirmController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Confirm password',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _submitting ? null : _submit,
                      child: _submitting
                          ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                          : const Text('Reset Password'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
