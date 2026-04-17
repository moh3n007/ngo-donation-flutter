import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../../inventory/domain/entities/inventory_item.dart';
import '../../domain/entities/donation_enums.dart';
import '../../domain/entities/donation_line_input.dart';
import '../providers/donation_providers.dart';
import '../widgets/in_kind_donation_line_card.dart';
import '../widgets/inventory_picker_field.dart';

enum _CreateKind { cash, inKind }

/// Create cash or in-kind donation (client-validated before API).
///
/// When [prefillInKindInventory] is set (e.g. from inventory list), the form
/// opens in in-kind mode with that product selected on the first line.
class CreateDonationScreen extends ConsumerStatefulWidget {
  const CreateDonationScreen({super.key, this.prefillInKindInventory});

  /// Optional inventory row to pre-select for an in-kind donation.
  final InventoryItem? prefillInKindInventory;

  @override
  ConsumerState<CreateDonationScreen> createState() =>
      _CreateDonationScreenState();
}

class _InKindLine {
  _InKindLine() : quantity = TextEditingController(text: '1');

  InventoryItem? selectedInventory;
  final TextEditingController quantity;
}

class _CreateDonationScreenState extends ConsumerState<CreateDonationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amount = TextEditingController();
  _CreateKind _kind = _CreateKind.cash;
  final List<_InKindLine> _lines = [_InKindLine()];

  @override
  void initState() {
    super.initState();
    final pre = widget.prefillInKindInventory;
    final id = pre?.id;
    if (pre != null && id != null && id >= 1) {
      _kind = _CreateKind.inKind;
      _lines[0].selectedInventory = pre;
    }
  }

  @override
  void dispose() {
    _amount.dispose();
    for (final l in _lines) {
      l.quantity.dispose();
    }
    super.dispose();
  }

  void _addLine() {
    setState(() {
      _lines.add(_InKindLine());
    });
  }

  void _removeLine(int index) {
    if (_lines.length <= 1) {
      return;
    }
    setState(() {
      final removed = _lines.removeAt(index);
      removed.quantity.dispose();
    });
  }

  void _adjustQuantity(_InKindLine line, int delta) {
    final raw = line.quantity.text.trim();
    final parsed = int.tryParse(raw);
    final n = parsed ?? 0;
    final next = (n + delta).clamp(1, 999999);
    setState(() {
      line.quantity.text = '$next';
    });
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final create = ref.read(createDonationUseCaseProvider);
    if (_kind == _CreateKind.cash) {
      final raw = _amount.text.trim().replaceAll(',', '.');
      final amount = double.tryParse(raw);
      if (amount == null || amount <= 0) {
        return;
      }
      final result = await create(
        kind: DonationTypeKind.cash,
        cashAmount: amount,
        lines: null,
      );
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
      showAppSnackBar(context, AppLocalizations.of(context)!.donationCreateSuccess);
      Navigator.of(context).pop(true);
      return;
    }

    final lines = <DonationLineInput>[];
    for (final row in _lines) {
      final id = row.selectedInventory?.id;
      final q = int.tryParse(row.quantity.text.trim());
      if (id == null || id < 1 || q == null || q < 1) {
        continue;
      }
      lines.add(DonationLineInput(inventoryId: id, quantity: q));
    }
    if (lines.isEmpty) {
      showAppSnackBar(
        context,
        AppLocalizations.of(context)!.donationCreateInKindRequired,
        kind: AppSnackKind.error,
      );
      return;
    }

    final result = await create(
      kind: DonationTypeKind.inKind,
      cashAmount: null,
      lines: lines,
    );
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
    showAppSnackBar(context, AppLocalizations.of(context)!.donationCreateSuccess);
    Navigator.of(context).pop(true);
  }

  InputDecoration _deco({
    required ColorScheme scheme,
    required String label,
    required Widget prefixIcon,
    String? hint,
  }) {
    final radius = BorderRadius.circular(12);
    final baseBorder = OutlineInputBorder(borderRadius: radius);
    final errorBorder = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: scheme.error),
    );
    return InputDecoration(
      labelText: label,
      hintText: hint,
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

  Widget _buildQuantityStepper(
    _InKindLine line,
    AppLocalizations l10n,
    ColorScheme scheme,
  ) {
    final radius = BorderRadius.circular(12);
    final border = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.45)),
    );
    final focused = OutlineInputBorder(
      borderRadius: radius,
      borderSide: BorderSide(color: scheme.primary, width: 1.5),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Material(
          color: scheme.secondaryContainer.withValues(alpha: 0.65),
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            onTap: () => _adjustQuantity(line, -1),
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 48,
              height: 52,
              child: Icon(
                Icons.remove_rounded,
                color: scheme.onSecondaryContainer,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextFormField(
            controller: line.quantity,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
            decoration: InputDecoration(
              hintText: l10n.donationCreateQuantityHint,
              filled: true,
              fillColor: scheme.surface.withValues(alpha: 0.65),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
              border: border,
              enabledBorder: border,
              focusedBorder: focused,
              errorBorder: OutlineInputBorder(
                borderRadius: radius,
                borderSide: BorderSide(color: scheme.error),
              ),
            ),
            validator: (v) {
              final t = v?.trim() ?? '';
              if (t.isEmpty) {
                return l10n.donationCreateQuantityInvalid;
              }
              final n = int.tryParse(t);
              if (n == null || n < 1) {
                return l10n.donationCreateQuantityInvalid;
              }
              return null;
            },
            autovalidateMode: AutovalidateMode.onUserInteraction,
          ),
        ),
        const SizedBox(width: 10),
        Material(
          color: scheme.tertiaryContainer.withValues(alpha: 0.75),
          borderRadius: BorderRadius.circular(12),
          child: InkWell(
            onTap: () => _adjustQuantity(line, 1),
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 48,
              height: 52,
              child: Icon(
                Icons.add_rounded,
                color: scheme.onTertiaryContainer,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Form(
      key: _formKey,
      child: Scaffold(
        backgroundColor: scheme.surfaceContainer,
        appBar: AppBar(
          title: Text(l10n.donationCreateTitle),
          backgroundColor: scheme.surfaceContainer,
          surfaceTintColor: Colors.transparent,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.donationCreateKindHeading,
                  style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                SegmentedButton<_CreateKind>(
                  segments: [
                    ButtonSegment<_CreateKind>(
                      value: _CreateKind.cash,
                      label: Text(l10n.donationTypeCash),
                      icon: const Icon(Icons.payments_outlined),
                    ),
                    ButtonSegment<_CreateKind>(
                      value: _CreateKind.inKind,
                      label: Text(l10n.donationTypeInKind),
                      icon: const Icon(Icons.inventory_2_outlined),
                    ),
                  ],
                  selected: {_kind},
                  onSelectionChanged: (Set<_CreateKind> next) {
                    setState(() {
                      _kind = next.first;
                    });
                  },
                ),
                const SizedBox(height: 24),
                if (_kind == _CreateKind.cash) ...[
                  TextFormField(
                    controller: _amount,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: _deco(
                      scheme: scheme,
                      label: l10n.donationCreateAmountLabel,
                      hint: l10n.donationCreateAmountHint,
                      prefixIcon: Icon(
                        Icons.attach_money_rounded,
                        color: scheme.primary,
                      ),
                    ),
                    validator: (v) {
                      final t = v?.trim() ?? '';
                      if (t.isEmpty) {
                        return l10n.donationCreateAmountRequired;
                      }
                      final n = double.tryParse(t.replaceAll(',', '.'));
                      if (n == null || n <= 0) {
                        return l10n.donationCreateAmountInvalid;
                      }
                      return null;
                    },
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                  ),
                ] else ...[
                  Row(
                    children: [
                      Icon(
                        Icons.info_outline_rounded,
                        size: 22,
                        color: scheme.primary,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          l10n.donationCreateInKindSectionTitle,
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.donationCreateInKindSectionBody,
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ...List<Widget>.generate(_lines.length, (int i) {
                    final line = _lines[i];
                    final n = i + 1;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: InKindDonationLineCard(
                        displayNumber: n,
                        title: l10n.donationCreateProductNumber(n),
                        showRemove: _lines.length > 1,
                        onRemove: () => _removeLine(i),
                        inventorySlot: FormField<InventoryItem?>(
                          key: ObjectKey(line),
                          initialValue: line.selectedInventory,
                          validator: (InventoryItem? v) {
                            if (v?.id == null) {
                              return l10n.donationCreateInventoryRequired;
                            }
                            return null;
                          },
                          builder: (FormFieldState<InventoryItem?> state) {
                            return InventoryPickerField(
                              value: state.value,
                              onChanged: (InventoryItem? inv) {
                                line.selectedInventory = inv;
                                state.didChange(inv);
                              },
                              errorText: state.errorText,
                              decoration: _deco(
                                scheme: scheme,
                                label: l10n.donationCreateInventoryItemLabel,
                                prefixIcon: Icon(
                                  Icons.search_rounded,
                                  color: scheme.primary,
                                ),
                              ),
                            );
                          },
                        ),
                        quantityLabel: l10n.donationCreateQuantityLabel,
                        quantitySlot: _buildQuantityStepper(line, l10n, scheme),
                      ),
                    );
                  }),
                  OutlinedButton.icon(
                    onPressed: _addLine,
                    icon: Icon(
                      Icons.add_circle_outline_rounded,
                      color: scheme.secondary,
                    ),
                    label: Text(l10n.donationCreateAddAnotherItem),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      foregroundColor: scheme.onSurface,
                      side: BorderSide(
                        color: scheme.outlineVariant.withValues(alpha: 0.65),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        bottomNavigationBar: ColoredBox(
          color: scheme.surfaceContainer,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _submit,
                  child: Text(l10n.donationCreateSubmit),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
