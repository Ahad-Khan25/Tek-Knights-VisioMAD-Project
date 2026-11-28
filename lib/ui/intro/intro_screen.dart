import 'package:flutter/material.dart';

/// Phase 0 placeholder for Teammate 2.
/// Calls [onFinished] immediately on first frame so the app proceeds directly.
class IntroScreen extends StatefulWidget {
  final VoidCallback onFinished;

  const IntroScreen({
    super.key,
    required this.onFinished,
  });

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        widget.onFinished();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
