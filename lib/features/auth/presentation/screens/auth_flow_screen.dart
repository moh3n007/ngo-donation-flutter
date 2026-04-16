import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../providers/auth_notifier.dart';
import '../state/auth_state.dart';

/// Login and register entry (no access to main shell until authenticated).
class AuthFlowScreen extends ConsumerStatefulWidget {
  const AuthFlowScreen({super.key});

  @override
  ConsumerState<AuthFlowScreen> createState() => _AuthFlowScreenState();
}

class _AuthFlowScreenState extends ConsumerState<AuthFlowScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  final _loginEmail = TextEditingController();
  final _loginPassword = TextEditingController();
  final _registerName = TextEditingController();
  final _registerEmail = TextEditingController();
  final _registerPassword = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _loginEmail.dispose();
    _loginPassword.dispose();
    _registerName.dispose();
    _registerEmail.dispose();
    _registerPassword.dispose();
    super.dispose();
  }

  Future<void> _submitLogin() async {
    FocusScope.of(context).unfocus();
    await ref
        .read(authNotifierProvider.notifier)
        .login(email: _loginEmail.text.trim(), password: _loginPassword.text);
  }

  Future<void> _submitRegister() async {
    FocusScope.of(context).unfocus();
    await ref
        .read(authNotifierProvider.notifier)
        .register(
          fullName: _registerName.text.trim(),
          email: _registerEmail.text.trim(),
          password: _registerPassword.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final auth = ref.watch(authNotifierProvider);
    final theme = Theme.of(context);

    ref.listen<AuthState>(authNotifierProvider, (previous, next) {
      final msg = next.lastErrorMessage;
      if (msg == null || msg == previous?.lastErrorMessage) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.authTitle),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(text: l10n.authTabLogin),
            Tab(text: l10n.authTabRegister),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _AuthForm(
            isLoading: auth.isLoading,
            submitLabel: l10n.authLoginButton,
            onSubmit: _submitLogin,
            fields: [
              TextField(
                controller: _loginEmail,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                decoration: InputDecoration(labelText: l10n.authFieldEmail),
              ),
              TextField(
                controller: _loginPassword,
                obscureText: true,
                autofillHints: const [AutofillHints.password],
                decoration: InputDecoration(labelText: l10n.authFieldPassword),
              ),
            ],
          ),
          _AuthForm(
            isLoading: auth.isLoading,
            submitLabel: l10n.authRegisterButton,
            onSubmit: _submitRegister,
            fields: [
              TextField(
                controller: _registerName,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(labelText: l10n.authFieldFullName),
              ),
              TextField(
                controller: _registerEmail,
                keyboardType: TextInputType.emailAddress,
                autofillHints: const [AutofillHints.email],
                decoration: InputDecoration(labelText: l10n.authFieldEmail),
              ),
              TextField(
                controller: _registerPassword,
                obscureText: true,
                decoration: InputDecoration(labelText: l10n.authFieldPassword),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 16),
          child: Text(
            l10n.authDonorOnlyHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class _AuthForm extends StatelessWidget {
  const _AuthForm({
    required this.isLoading,
    required this.submitLabel,
    required this.onSubmit,
    required this.fields,
  });

  final bool isLoading;
  final String submitLabel;
  final VoidCallback onSubmit;
  final List<Widget> fields;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...fields.map(
            (w) =>
                Padding(padding: const EdgeInsets.only(bottom: 16), child: w),
          ),
          FilledButton(
            onPressed: isLoading ? null : onSubmit,
            child: isLoading
                ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(submitLabel),
          ),
        ],
      ),
    );
  }
}
