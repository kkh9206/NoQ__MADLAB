import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';
import '../../widgets/common_widgets.dart';

class VendorLoginScreen extends StatefulWidget {
  const VendorLoginScreen({super.key});
  @override
  State<VendorLoginScreen> createState() => _VendorLoginScreenState();
}

class _VendorLoginScreenState extends State<VendorLoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _login() async {
    setState(() { _loading = true; _error = null; });
    try {
      final res = await ApiService.vendorLogin(
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text,
      );
      if (res['token'] != null) {
        await ApiService.saveToken(res['token'], 'vendor');
        if (mounted) Navigator.pushReplacementNamed(context, '/vendor-home');
      } else {
        setState(() => _error = res['message'] ?? 'Login failed');
      }
    } catch (e) {
      setState(() => _error = 'Connection error. Is your server running?');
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
                Text('Vendor Login', style: kHandwritingMedium),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}