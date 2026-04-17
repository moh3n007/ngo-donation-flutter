import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../app/localization/l10n/app_localizations.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../inventory/domain/usecases/get_inventory_details.dart';
import '../../../inventory/presentation/providers/inventory_providers.dart';
import '../../domain/entities/donation_detail.dart';
import '../../domain/usecases/delete_donation.dart';
import '../../domain/usecases/get_donation_details.dart';
import '../providers/donation_notifier.dart';
import '../providers/donation_providers.dart';
import '../widgets/donation_detail_sections.dart';

/// Full donation detail with optional delete when status is pending.
class DonationDetailScreen extends ConsumerStatefulWidget {
  const DonationDetailScreen({super.key, required this.donationId});

  final int donationId;

  @override
  ConsumerState<DonationDetailScreen> createState() =>
      _DonationDetailScreenState();
}

class _DonationDetailScreenState extends ConsumerState<DonationDetailScreen> {
  bool _loading = true;
  String? _errorMessage;
  DonationDetail? _detail;
  final Map<int, String> _inventoryTitles = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _load();
    });
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _errorMessage = null;
    });
    final useCase = ref.read(getDonationDetailsUseCaseProvider);
    final result = await useCase(GetDonationDetailsParams(id: widget.donationId));
    if (!mounted) {
      return;
    }
    if (result.isFailure) {
      setState(() {
        _loading = false;
        _errorMessage = result.failureOrNull?.message;
      });
      return;
    }
    final detail = result.valueOrNull!;
    await _resolveInventoryNames(detail);
    if (!mounted) {
      return;
    }
    setState(() {
      _loading = false;
      _detail = detail;
    });
  }

  Future<void> _resolveInventoryNames(DonationDetail detail) async {
    final inv = ref.read(getInventoryDetailsUseCaseProvider);
    final ids = detail.lines.map((e) => e.inventoryId).whereType<int>().toSet();
    for (final id in ids) {
      final r = await inv(GetInventoryDetailsParams(id: id));
      if (!mounted) {
        return;
      }
      if (r.isSuccess) {
        final item = r.valueOrNull!;
        final name = item.itemName?.trim();
        if (name != null && name.isNotEmpty) {
          _inventoryTitles[id] = name;
        }
      }
    }
  }

  Future<void> _confirmDelete() async {
    final l10n = AppLocalizations.of(context)!;
    final go = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          title: Text(l10n.donationDeleteConfirmTitle),
          content: Text(l10n.donationDeleteConfirmBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: Text(l10n.commonCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(ctx).pop(true),
              child: Text(l10n.donationDeleteLabel),
            ),
          ],
        );
      },
    );
    if (go != true || !mounted) {
      return;
    }
    final del = ref.read(deleteDonationUseCaseProvider);
    final result = await del(DeleteDonationParams(id: widget.donationId));
    if (!mounted) {
      return;
    }
    if (result.isFailure) {
      showAppSnackBar(
        context,
        result.failureOrNull?.message ?? '',
        kind: AppSnackKind.error,
      );
      return;
    }
    showAppSnackBar(context, l10n.donationDeleteSuccess);
    await ref.read(donationNotifierProvider.notifier).refresh();
    if (!mounted) {
      return;
    }
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: scheme.surfaceContainer,
      appBar: AppBar(
        backgroundColor: scheme.surfaceContainer,
        surfaceTintColor: Colors.transparent,
        title: Text(l10n.donationDetailTitle),
        actions: [
          if (_detail?.canDelete == true)
            IconButton(
              tooltip: l10n.donationDeleteLabel,
              onPressed: _confirmDelete,
              icon: const Icon(Icons.delete_outline_rounded),
            ),
        ],
      ),
      body: _loading
          ? const AppLoadingBody(message: null)
          : _errorMessage != null
          ? AppErrorState(
              message: _errorMessage!.trim().isNotEmpty
                  ? _errorMessage!.trim()
                  : l10n.donationDetailLoadError,
              retryLabel: l10n.homeRetry,
              onRetry: _load,
            )
          : _detail == null
          ? AppEmptyState(
              title: l10n.donationDetailLoadError,
              message: '',
              icon: Icons.volunteer_activism_outlined,
            )
          : DonationDetailSections(
              detail: _detail!,
              inventoryNameById: _inventoryTitles,
            ),
    );
  }
}
