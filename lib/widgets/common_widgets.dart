import 'package:flutter/material.dart';
import '../constants.dart';

// ─── NoQ App Bar ─────────────────────────────────────────────────────────────
class NoQAppBar extends StatelessWidget implements PreferredSizeWidget {
  final List<Widget>? actions;
  const NoQAppBar({super.key, this.actions});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: kBgGreen,
      elevation: 0,
      title: Text('NoQ', style: kHandwritingLarge.copyWith(fontSize: 24)),
      centerTitle: false,
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

// ─── Pink Card ───────────────────────────────────────────────────────────────
class PinkCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  const PinkCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kLightPink,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }
}

// ─── Dark Purple Button ───────────────────────────────────────────────────────
class NoQButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isOutlined;
  const NoQButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return isOutlined
        ? OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: kDarkPurple),
              foregroundColor: kDarkPurple,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(label, style: kHandwritingSmall),
          )
        : ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: kDarkPurple,
              foregroundColor: kWhite,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: Text(label, style: kHandwritingSmall.copyWith(color: kWhite)),
          );
  }
}

// ─── Input Field ─────────────────────────────────────────────────────────────
class NoQTextField extends StatelessWidget {
  final String hint;
  final TextEditingController controller;
  final bool obscure;
  final TextInputType? keyboardType;
  const NoQTextField({
    super.key,
    required this.hint,
    required this.controller,
    this.obscure = false,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      style: kBodyText,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: kBodyText.copyWith(color: Colors.grey),
        filled: true,
        fillColor: kWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }
}

// ─── Loading Indicator ───────────────────────────────────────────────────────
class NoQLoader extends StatelessWidget {
  const NoQLoader({super.key});
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: kDarkPurple),
    );
  }
}

// ─── Green Background Scaffold ───────────────────────────────────────────────
class NoQScaffold extends StatelessWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;
  const NoQScaffold({super.key, required this.body, this.appBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBgGreen,
      appBar: appBar,
      body: body,
    );
  }
}