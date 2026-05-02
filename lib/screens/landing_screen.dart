import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/common_widgets.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return NoQScaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ── Hero Section ──────────────────────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  Text('Order Smart.\nSkip the Queue.',
                      style: kHandwritingLarge.copyWith(fontSize: 36),
                      textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  Text('Your campus canteen, now online.',
                      style: kBodyText.copyWith(
                          color: kDarkPurple.withOpacity(0.7)),
                      textAlign: TextAlign.center),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      NoQButton(
                        label: 'Get Started',
                        onPressed: () =>
                            Navigator.pushNamed(context, '/signup'),
                      ),
                      const SizedBox(width: 16),
                      NoQButton(
                        label: 'Login',
                        isOutlined: true,
                        onPressed: () =>
                            Navigator.pushNamed(context, '/login-type'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ── Feature Cards ─────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
                children: const [
                  _FeatureCard(
                      icon: '⏰',
                      title: 'Skip the Queue',
                      desc:
                          'Pre-order your meals and collect them when ready.'),
                  _FeatureCard(
                      icon: '💳',
                      title: 'Credit Payments',
                      desc:
                          'Recharge once, eat anytime. 100% cashless.'),
                  _FeatureCard(
                      icon: '🍔',
                      title: 'Smart Digital Menu',
                      desc: 'Browse live menus and daily specials.'),
                  _FeatureCard(
                      icon: '📦',
                      title: 'Real-Time Tracking',
                      desc: 'Track from "Preparing" to "Ready for Pickup".'),
                  _FeatureCard(
                      icon: '🏪',
                      title: 'Vendor Dashboard',
                      desc: 'Manage orders, menus, and view sales insights.'),
                  _FeatureCard(
                      icon: '🔒',
                      title: 'Secure & Simple',
                      desc: 'All transactions and logins are protected.'),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ── How It Works ──────────────────────────────────────────────
            PinkCard(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Text('How It Works', style: kHandwritingMedium),
                  const SizedBox(height: 8),
                  Text('Sign up. Add credits. Order. Pick up – simple!',
                      style: kBodyText, textAlign: TextAlign.center),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ── Footer ────────────────────────────────────────────────────
            Container(
              width: double.infinity,
              color: kFooterDark,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Text('NoQ',
                      style: kHandwritingLarge.copyWith(color: kWhite)),
                  const SizedBox(height: 8),
                  Text('Canteen Credit System – Order Smart. Skip the Queue.',
                      style: kBodyText.copyWith(color: kWhite.withOpacity(0.7)),
                      textAlign: TextAlign.center),
                  const SizedBox(height: 8),
                  Text('support@noq.com',
                      style: kBodyText.copyWith(color: kWhite.withOpacity(0.6))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final String icon, title, desc;
  const _FeatureCard(
      {required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kBgGreen, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 6),
          Text(title, style: kHandwritingSmall.copyWith(fontSize: 14)),
          const SizedBox(height: 4),
          Text(desc,
              style: kBodyText.copyWith(fontSize: 11),
              maxLines: 3,
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}