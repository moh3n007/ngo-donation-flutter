import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/auth_notifier.dart';

/// Shows while [AuthPhase.unknown]; triggers one-shot session restore.
class SessionSplashScreen extends ConsumerStatefulWidget {
  const SessionSplashScreen({super.key});

  @override
  ConsumerState<SessionSplashScreen> createState() =>
      _SessionSplashScreenState();
}

class _SessionSplashScreenState extends ConsumerState<SessionSplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(authNotifierProvider.notifier).restoreSession();
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
