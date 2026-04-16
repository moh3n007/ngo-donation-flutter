import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../../../../app/session/app_session_notifier.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../providers/auth_notifier.dart';
import '../state/auth_state.dart';
import '../validation/auth_input_validators.dart';
import '../widgets/auth_brand_header.dart';
import '../widgets/auth_screen_shell.dart';
import 'auth_page_navigation.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    await ref
        .read(authNotifierProvider.notifier)
        .login(email: _email.text.trim(), password: _password.text);
    if (!mounted) {
      return;
    }
    if (ref.read(authNotifierProvider).phase == AuthPhase.authenticated) {
      await ref.read(appSessionNotifierProvider.notifier).completeAfterSignIn();
    }
  }

  void _openRegister() {
    replaceWithRegisterScreen(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final v = AuthInputValidators(l10n);
    final auth = ref.watch(authNotifierProvider);
    final scheme = Theme.of(context).colorScheme;

    ref.listen<AuthState>(authNotifierProvider, (previous, next) {
      final msg = next.lastErrorMessage;
      if (msg == null || msg == previous?.lastErrorMessage) {
        return;
      }
      showAppSnackBar(context, msg, kind: AppSnackKind.error);
    });

    final radius = BorderRadius.circular(12);
    final baseBorder = OutlineInputBorder(borderRadius: radius);
    final errorBorder = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: scheme.error),
    );

    InputDecoration fieldDecoration({
      required String label,
      required Widget prefixIcon,
    }) {
      return InputDecoration(
        labelText: label,
        prefixIcon: prefixIcon,
        filled: true,
        fillColor: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
        border: baseBorder,
        enabledBorder: baseBorder,
        focusedBorder: baseBorder.copyWith(
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        errorBorder: errorBorder,
        focusedErrorBorder: errorBorder,
      );
    }

    return Scaffold(
      body: AuthScreenShell(
        header: AuthBrandHeader(
          title: l10n.authLoginHeadline,
          subtitle: l10n.authLoginSubtitle,
        ),
        cardChild: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.email],
                validator: v.email,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: fieldDecoration(
                  label: l10n.authFieldEmail,
                  prefixIcon: Icon(
                    Icons.mail_outline_rounded,
                    color: scheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _password,
                obscureText: true,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                autofillHints: const [AutofillHints.password],
                validator: v.password,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                decoration: fieldDecoration(
                  label: l10n.authFieldPassword,
                  prefixIcon: Icon(
                    Icons.lock_outline_rounded,
                    color: scheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: auth.isLoading ? null : _submit,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: auth.isLoading
                    ? SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: scheme.onPrimary,
                        ),
                      )
                    : Text(l10n.authLoginButton),
              ),
            ],
          ),
        ),
        belowCard: Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 4,
          runSpacing: 0,
          children: [
            Text(
              l10n.authNoAccountPrompt,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
            ),
            TextButton(
              onPressed: auth.isLoading ? null : _openRegister,
              child: Text(l10n.authRegisterButton),
            ),
          ],
        ),
      ),
    );
  }
}
