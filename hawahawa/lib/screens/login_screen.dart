import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hawahawa/providers/auth_provider.dart';
import 'package:hawahawa/constants/colors.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController displayNameController;
  late TextEditingController usernameController;
  bool isSignupMode = false;
  bool obscurePassword = true;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    displayNameController = TextEditingController();
    usernameController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    displayNameController.dispose();
    usernameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: kDarkPrimary,
      appBar: AppBar(
        title: Text(isSignupMode ? 'Create Account' : 'Login'),
        backgroundColor: kDarkPrimary,
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 40),
          Text(
            isSignupMode ? 'SIGN UP' : 'LOGIN',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: kDarkAccent,
            ),
          ),
          const SizedBox(height: 40),
          if (authState.error != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.withValues(alpha: 0.1),
                border: Border.all(color: Colors.red),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                authState.error!,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          if (authState.error != null) const SizedBox(height: 20),
          TextField(
            controller: emailController,
            style: const TextStyle(color: kDarkText),
            decoration: InputDecoration(
              hintText: 'Email',
              hintStyle: TextStyle(color: kDarkText.withValues(alpha: 0.5)),
              filled: true,
              fillColor: kDarkSecondary,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(16),
            ),
            enabled: !authState.isLoading,
          ),
          const SizedBox(height: 16),
          if (isSignupMode) ...[
            TextField(
              controller: displayNameController,
              style: const TextStyle(color: kDarkText),
              decoration: InputDecoration(
                hintText: 'Display Name',
                hintStyle: TextStyle(color: kDarkText.withValues(alpha: 0.5)),
                filled: true,
                fillColor: kDarkSecondary,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.all(16),
              ),
              enabled: !authState.isLoading,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: usernameController,
              style: const TextStyle(color: kDarkText),
              decoration: InputDecoration(
                hintText: 'Username',
                hintStyle: TextStyle(color: kDarkText.withValues(alpha: 0.5)),
                filled: true,
                fillColor: kDarkSecondary,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.all(16),
              ),
              enabled: !authState.isLoading,
            ),
            const SizedBox(height: 16),
          ],
          TextField(
            controller: passwordController,
            style: const TextStyle(color: kDarkText),
            obscureText: obscurePassword,
            decoration: InputDecoration(
              hintText: 'Password',
              hintStyle: TextStyle(color: kDarkText.withValues(alpha: 0.5)),
              filled: true,
              fillColor: kDarkSecondary,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.all(16),
              suffixIcon: IconButton(
                icon: Icon(
                  obscurePassword ? Icons.visibility_off : Icons.visibility,
                  color: kDarkAccent,
                ),
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
              ),
            ),
            enabled: !authState.isLoading,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kDarkAccent,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: authState.isLoading ? null : _handleAuthAction,
            child: authState.isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      color: kDarkText,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    isSignupMode ? 'Sign Up' : 'Login',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: kDarkPrimary,
                    ),
                  ),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: authState.isLoading
                ? null
                : () {
                    setState(() {
                      isSignupMode = !isSignupMode;
                      emailController.clear();
                      passwordController.clear();
                      displayNameController.clear();
                      usernameController.clear();
                    });
                  },
            child: Text(
              isSignupMode
                  ? 'Already have an account? Login'
                  : 'Don\'t have an account? Sign Up',
              style: const TextStyle(color: kDarkAccent),
            ),
          ),
        ],
      ),
    );
  }

  void _handleAuthAction() {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email and password are required')),
      );
      return;
    }

    if (isSignupMode) {
      final displayName = displayNameController.text.trim();
      final username = usernameController.text.trim();

      if (displayName.isEmpty || username.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('All fields are required for signup')),
        );
        return;
      }

      ref
          .read(authProvider.notifier)
          .signup(email, password, displayName, username);
    } else {
      ref.read(authProvider.notifier).login(email, password);
    }
  }
}
