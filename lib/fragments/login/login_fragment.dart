import 'package:flutter/material.dart';

class LoginFragment extends StatefulWidget {
  const LoginFragment({super.key});

  @override
  _LoginFragmentState createState() => _LoginFragmentState();
}

class _LoginFragmentState extends State<LoginFragment> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _showError = false;

  // Function to handle login logic
  void _login(BuildContext context) {
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    // Hardcoded users for authentication
    if ((username == 'admin' && password == 'admin') ||
        (username == 'demo' && password == 'demo')) {
      // Navigate to the home page
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      // Show error message if credentials are incorrect
      setState(() {
        _showError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // Make the screen scrollable
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const Text(
              'Use the following hardcoded users:',
              style: TextStyle(fontSize: 14),
            ),
            const Text('admin/admin', style: TextStyle(fontSize: 14)),
            const Text('demo/demo', style: TextStyle(fontSize: 14)),
            const SizedBox(height: 16),

            // Username TextField
            TextField(
              controller: _usernameController,
              onTap: () {
                _usernameController.clear(); // Clear placeholder when focused
              },
              decoration: InputDecoration(
                labelText: 'Username',
                errorText: _showError ? 'Invalid username or password' : null,
              ),
            ),
            const SizedBox(height: 16),

            // Password TextField
            TextField(
              controller: _passwordController,
              obscureText: true,
              onTap: () {
                _passwordController.clear(); // Clear placeholder when focused
              },
              decoration: InputDecoration(
                labelText: 'Password',
                errorText: _showError ? 'Invalid username or password' : null,
              ),
            ),
            const SizedBox(height: 16),

            // Login Button
            ElevatedButton(
              onPressed: () => _login(context),
              child: const Text('Login'),
            ),
            const SizedBox(height: 16),

            // Forget Password Link
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Coming Soon'),
                    content:
                        const Text('This feature is coming in the future.'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Forgot Password?'),
            ),

            // Sign Up Link
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Coming Soon'),
                    content:
                        const Text('This feature is coming in the future.'),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                );
              },
              child: const Text('Sign Up'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
