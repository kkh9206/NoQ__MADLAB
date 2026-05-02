import 'package:flutter/material.dart';
import '../constants.dart';
import '../widgets/common_widgets.dart';

class LoginTypeScreen extends StatelessWidget {
  const LoginTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return NoQScaffold(
      appBar: NoQAppBar(),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: PinkCard(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Choose Login Type', style: kHandwritingMedium),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: NoQButton(
                    label: 'Student Login',
                    onPressed: () =>
                        Navigator.pushNamed(context, '/student-login'),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: NoQButton(
                    label: 'Vendor Login',
                    onPressed: () =>
                        Navigator.pushNamed(context, '/vendor-login'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}