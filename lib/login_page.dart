import 'package:flutter/material.dart';


List<Map<String, String>> credentials = [
  {'username': 'admin', 'password': '1234'},
];
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {

    final usernameController = TextEditingController();
    final passwordController = TextEditingController();
    final errorMessage = ValueNotifier<String>('');
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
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
                  style: const TextStyle(color: Colors.red),
                );
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                bool found = credentials.any((cred) =>
                cred['username'] == usernameController.text &&
                    cred['password'] == passwordController.text);

                if (found) {
                  Navigator.pushReplacementNamed(context, '/home');
                } else {

                  errorMessage.value = 'Invalid username or password!';
                }
              },
              child: const Text('Login'),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/register');
              },
              child: const Text('Don\'t have an account? Register'),
            ),
          ],
        ),
      ),
    );
  }
}