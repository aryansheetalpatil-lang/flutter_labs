import 'package:flutter/material.dart';
import 'login_page.dart';
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});
  @override
  Widget build(BuildContext context) {
    final usernameController = TextEditingController();
    final passwordController = TextEditingController();
    final errorMessage = ValueNotifier<String>('');
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: usernameController,
              decoration: const InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ValueListenableBuilder<String>(
              valueListenable: errorMessage,
              builder: (context, value, child) {
                return Text(
                  value,
                  style: TextStyle(
                    color: value == 'Registered successfully!'
                        ? Colors.green
                        : Colors.red,
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                String username = usernameController.text.trim();
                String password = passwordController.text.trim();

                if (username.isEmpty || password.isEmpty) {
                  errorMessage.value = 'Please fill in all fields!';
                  return;
                }

                bool exists = credentials.any(
                      (cred) => cred['username'] == username,
                );

                if (exists) {
                  errorMessage.value = 'Username already taken!';
                } else {
                  credentials.add({
                    'username': username,
                    'password': password,
                  });
                  errorMessage.value = 'Registered successfully!';
                }
              },
              child: const Text('Register'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Already have an account? Login'),
            ),
          ],
        ),
      ),
    );
  }
}