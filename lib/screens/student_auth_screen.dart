import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';
import '../../widgets/common_widgets.dart';

// ─── Student Signup ──────────────────────────────────────────────────────────
class StudentSignupScreen extends StatefulWidget {
  const StudentSignupScreen({super.key});
  @override
  State<StudentSignupScreen> createState() => _StudentSignupScreenState();
}

class _StudentSignupScreenState extends State<StudentSignupScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _signup() async {
  setState(() { 
    _loading = true; 
    _error = null; 
  });

  // Simulate a network delay for a realistic feel
  await Future.delayed(const Duration(seconds: 1));

  // Directly navigate to the home screen
  if (mounted) {
    Navigator.pushReplacementNamed(context, '/student-home');
  }

  setState(() => _loading = false);
}

  @override
  Widget build(BuildContext context) {
    return NoQScaffold(
      appBar: NoQAppBar(),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: PinkCard(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                Text('Student Sign Up', style: kHandwritingMedium),
                const SizedBox(height: 24),
                NoQTextField(hint: 'Full Name', controller: _nameCtrl),
                const SizedBox(height: 12),
                NoQTextField(
                  hint: 'Email',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                NoQTextField(
                  hint: 'Password',
                  controller: _passCtrl,
                  obscure: true,
                ),
                if (_error != null) ...[
                  const SizedBox(height: 10),
                  Text(_error!,
                      style: kBodyText.copyWith(color: Colors.red),
                      textAlign: TextAlign.center),
                ],
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: _loading
                      ? const NoQLoader()
                      : NoQButton(label: 'Sign Up', onPressed: _signup),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/student-login'),
                  child: Text('Already have an account? Login',
                      style: kBodyText.copyWith(
                          decoration: TextDecoration.underline)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Student Login ───────────────────────────────────────────────────────────
class StudentLoginScreen extends StatefulWidget {
  const StudentLoginScreen({super.key});
  @override
  State<StudentLoginScreen> createState() => _StudentLoginScreenState();
}

class _StudentLoginScreenState extends State<StudentLoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _login() async {
  setState(() { _loading = true; _error = null; });
  
  // 1. Add a small delay to make it look like it's "thinking"
  await Future.delayed(const Duration(seconds: 1));

  // 2. Instead of calling ApiService, just jump to the home screen
  if (mounted) {
    Navigator.pushReplacementNamed(context, '/student-home');
  }
  
  setState(() => _loading = false);
}

  @override
  Widget build(BuildContext context) {
    return NoQScaffold(
      appBar: NoQAppBar(),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: PinkCard(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                Text('Student Login', style: kHandwritingMedium),
                const SizedBox(height: 24),
                NoQTextField(
                  hint: 'Email',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 12),
                NoQTextField(
                  hint: 'Password',
                  controller: _passCtrl,
                  obscure: true,
                ),
                if (_error != null) ...[
                  const SizedBox(height: 10),
                  Text(_error!,
                      style: kBodyText.copyWith(color: Colors.red),
                      textAlign: TextAlign.center),
                ],
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: _loading
                      ? const NoQLoader()
                      : NoQButton(label: 'Login', onPressed: _login),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/signup'),
                  child: Text("Don't have an account? Sign up",
                      style: kBodyText.copyWith(
                          decoration: TextDecoration.underline)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}