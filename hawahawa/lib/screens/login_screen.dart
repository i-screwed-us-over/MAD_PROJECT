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
  bool isSignupMode = false;
  bool obscurePassword = true;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    displayNameController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    displayNameController.dispose();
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
                color: Colors.red.withOpacity(0.1),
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
              hintStyle: TextStyle(color: kDarkText.withOpacity(0.5)),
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
          if (isSignupMode)
            TextField(
              controller: displayNameController,
              style: const TextStyle(color: kDarkText),
              decoration: InputDecoration(
                hintText: 'Display Name',
                hintStyle: TextStyle(color: kDarkText.withOpacity(0.5)),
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
          if (isSignupMode) const SizedBox(height: 16),
          TextField(
            controller: passwordController,
            style: const TextStyle(color: kDarkText),
            obscureText: obscurePassword,
            decoration: InputDecoration(
              hintText: 'Password',
              hintStyle: TextStyle(color: kDarkText.withOpacity(0.5)),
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
                onPressed: () =>
                    setState(() => obscurePassword = !obscurePassword),
              ),
            ),
            enabled: !authState.isLoading,
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: authState.isLoading
                ? null
                : () async {
                    if (isSignupMode) {
                      await ref
                          .read(authProvider.notifier)
                          .signup(
                            emailController.text.trim(),
                            passwordController.text,
                            displayNameController.text.trim(),
                          );
                    } else {
                      await ref
                          .read(authProvider.notifier)
                          .login(
                            emailController.text.trim(),
                            passwordController.text,
                          );
                    }
                    if (mounted && ref.read(authProvider).isAuthenticated) {
                      Navigator.of(context).pop();
                    }
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: kDarkAccent,
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: authState.isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation(kDarkPrimary),
                      strokeWidth: 2,
                    ),
                  )
                : Text(isSignupMode ? 'SIGN UP' : 'LOGIN'),
          ),
          const SizedBox(height: 16),
          TextButton(
            onPressed: authState.isLoading
                ? null
                : () => setState(() => isSignupMode = !isSignupMode),
            child: Text(
              isSignupMode
                  ? 'Already have an account? Login'
                  : "Don't have an account? Sign up",
              style: const TextStyle(color: kDarkAccent),
            ),
          ),
        ],
      ),
    );
  }
}
