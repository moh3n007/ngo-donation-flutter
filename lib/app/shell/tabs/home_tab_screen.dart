import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/di/providers.dart';
import '../../../core/error/failure.dart';
import '../../../core/network/health_remote_datasource.dart';
import '../../localization/l10n/app_localizations.dart';

/// Home tab: lightweight entry point; includes dev health probe (same as early scaffold).
class HomeTabScreen extends ConsumerStatefulWidget {
  const HomeTabScreen({super.key});

  @override
  ConsumerState<HomeTabScreen> createState() => _HomeTabScreenState();
}

class _HomeTabScreenState extends ConsumerState<HomeTabScreen> {
  bool _loading = false;
  String? _statusText;
  String? _errorText;

  Future<void> _runHealthCheck() async {
    setState(() {
      _loading = true;
      _statusText = null;
      _errorText = null;
    });
    try {
      final ds = ref.read(healthRemoteDataSourceProvider);
      final dto = await ds.fetchHealth();
      if (!mounted) {
        return;
      }
      setState(() {
        _loading = false;
        _statusText = dto.status ?? '—';
      });
    } on Failure catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _loading = false;
        _errorText = e.message ?? e.toString();
      });
    } catch (e) {
      if (!mounted) {
        return;
      }
      setState(() {
        _loading = false;
        _errorText = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final apiBaseUrl = ref.watch(environmentProvider).apiBaseUrl;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabHomeTitle)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.tabHomeIntro,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              Text(
                l10n.healthCheckSectionTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Text(
                l10n.healthCheckBaseUrlCaption,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 4),
              SelectableText(
                apiBaseUrl,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontFamily: 'monospace',
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _loading ? null : _runHealthCheck,
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.wifi_tethering),
                label: Text(
                  _loading ? l10n.healthCheckRunning : l10n.healthCheckButton,
                ),
              ),
              const SizedBox(height: 24),
              if (_statusText != null)
                Text(
                  l10n.healthCheckSuccess(_statusText!),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              if (_errorText != null)
                SelectableText(
                  l10n.healthCheckError(_errorText!),
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.error,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
