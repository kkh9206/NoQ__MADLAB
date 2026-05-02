import 'package:flutter/material.dart';
import '../../constants.dart';
import '../../services/api_service.dart';
import '../../widgets/common_widgets.dart';

class StudentHomeScreen extends StatefulWidget {
  const StudentHomeScreen({super.key});
  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> {
  String _name = '';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final res = await ApiService.getStudentProfile();
      setState(() {
        _name = res['name'] ?? res['user']?['name'] ?? 'Student';
        _loading = false;
      });
    } catch (_) {
      setState(() { _name = 'Student'; _loading = false; });
    }
  }

  Future<void> _logout() async {
    await ApiService.clearToken();
    if (mounted) Navigator.pushReplacementNamed(context, '/');
  }

  @override
  Widget build(BuildContext context) {
    return NoQScaffold(
      appBar: NoQAppBar(
        actions: [
          TextButton(
            onPressed: _logout,
            child: Text('Logout', style: kBodyText.copyWith(color: kDarkPurple)),
          ),
        ],
      ),
      body: _loading
          ? const NoQLoader()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  Center(
                    child: Text('Welcome, $_name!',
                        style: kHandwritingLarge, textAlign: TextAlign.center),
                  ),
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                        'Manage your canteen credits, orders, and account all in one place.',
                        style: kBodyText.copyWith(color: kDarkPurple.withOpacity(0.7)),
                        textAlign: TextAlign.center),
                  ),
                  const SizedBox(height: 32),

                  // ── 3 Dashboard Cards ─────────────────────────────────
                  _DashboardCard(
                    title: 'My Wallet',
                    desc: 'Check and recharge your canteen balance easily.',
                    buttonLabel: 'View Wallet',
                    onTap: () => Navigator.pushNamed(context, '/wallet'),
                  ),
                  const SizedBox(height: 16),
                  _DashboardCard(
                    title: 'My Orders',
                    desc: 'Track your previous and ongoing canteen orders.',
                    buttonLabel: 'View Orders',
                    onTap: () => Navigator.pushNamed(context, '/orders'),
                  ),
                  const SizedBox(height: 16),
                  _DashboardCard(
                    title: 'Menu',
                    desc: "See what's available in the canteen today.",
                    buttonLabel: 'View Menu',
                    onTap: () => Navigator.pushNamed(context, '/menu'),
                  ),
                ],
              ),
            ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title, desc, buttonLabel;
  final VoidCallback onTap;
  const _DashboardCard({
    required this.title,
    required this.desc,
    required this.buttonLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return PinkCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: kHandwritingMedium),
          const SizedBox(height: 8),
          Text(desc, style: kBodyText),
          const SizedBox(height: 12),
          NoQButton(label: buttonLabel, isOutlined: true, onPressed: onTap),
        ],
      ),
    );
  }
}