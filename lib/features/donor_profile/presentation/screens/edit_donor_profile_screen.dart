import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../domain/donor_profile_input_rules.dart';
import '../../domain/entities/donor_profile.dart';
import '../../domain/entities/update_donor_profile_params.dart';
import '../../domain/tr_phone_mask.dart';
import '../formatting/tr_phone_input_formatter.dart';
import '../providers/donor_profile_providers.dart';
import '../validation/donor_profile_field_validators.dart';
import '../widgets/donor_profile_screen_decor.dart';

/// Updates donor contact fields via PUT /api/Donor/me.
class EditDonorProfileScreen extends ConsumerStatefulWidget {
  const EditDonorProfileScreen({
    super.key,
    required this.initialProfile,
    required this.onSuccess,
    this.forbidExit = false,
  });

  final DonorProfile initialProfile;
  final Future<void> Function() onSuccess;

  /// When true (e.g. incomplete-profile gate), blocks back navigation until saved.
  final bool forbidExit;

  @override
  ConsumerState<EditDonorProfileScreen> createState() =>
      _EditDonorProfileScreenState();
}

class _EditDonorProfileScreenState
    extends ConsumerState<EditDonorProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _phone;
  late final TextEditingController _address;
  late final TextEditingController _city;
  late final TextEditingController _country;
  late final TextEditingController _organization;

  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    final p = widget.initialProfile;
    _phone = TextEditingController(
      text: TrPhoneMask.normalizeIncoming(p.phoneNumber),
    );
    _address = TextEditingController(text: p.address ?? '');
    _city = TextEditingController(text: p.city ?? '');
    _country = TextEditingController(text: p.country ?? '');
    _organization = TextEditingController(text: p.organizationName ?? '');
  }

  @override
  void dispose() {
    _phone.dispose();
    _address.dispose();
    _city.dispose();
    _country.dispose();
    _organization.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    setState(() => _submitting = true);
    final isCorporate = widget.initialProfile.donorTypeDiscriminator == 2;
    final params = UpdateDonorProfileParams(
      phoneNumber: TrPhoneMask.digitsForApi(_phone.text),
      address: _trimOrNull(_address.text),
      city: _trimOrNull(_city.text),
      country: _trimOrNull(_country.text),
      organizationName: isCorporate ? _trimOrNull(_organization.text) : null,
    );
    final result = await ref
        .read(updateDonorProfileUseCaseProvider)
        .call(params);
    if (!mounted) {
      return;
    }
    setState(() => _submitting = false);
    if (result.isFailure) {
      showAppSnackBar(
        context,
        result.failureOrNull?.message ?? 'Error',
        kind: AppSnackKind.error,
      );
      return;
    }
    await widget.onSuccess();
  }

  String? _trimOrNull(String value) {
    final t = value.trim();
    return t.isEmpty ? null : t;
  }

  String _donorTypeLine(AppLocalizations l10n, int? d) {
    return switch (d) {
      1 => l10n.donorProfileDonorTypeOption1,
      2 => l10n.donorProfileDonorTypeOption2,
      null => '—',
      _ => l10n.donorProfileDonorTypeUnknown,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isCorporate = widget.initialProfile.donorTypeDiscriminator == 2;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final radius = BorderRadius.circular(14);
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
        fillColor: scheme.surface,
        border: baseBorder,
        enabledBorder: baseBorder,
        focusedBorder: baseBorder.copyWith(
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
        errorBorder: errorBorder,
        focusedErrorBorder: errorBorder,
      );
    }

    final topContentPadding =
        MediaQuery.paddingOf(context).top + kToolbarHeight;

    final scaffold = Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(l10n.donorProfileEditTitle),
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: !widget.forbidExit,
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: donorProfilePageBackdrop(scheme),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(top: topContentPadding),
                  child: SafeArea(
                    top: false,
                    bottom: false,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DonorProfileInfoHero(
                            scheme: scheme,
                            textTheme: textTheme,
                            subtitle: l10n.donorProfileEditSubtitle,
                            icon: Icons.edit_note_outlined,
                          ),
                          const SizedBox(height: 20),
                          DonorProfileOutlinePanel(
                            scheme: scheme,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  l10n.donorProfileReadOnlyDonorTypeLabel,
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  _donorTypeLine(
                                    l10n,
                                    widget
                                        .initialProfile
                                        .donorTypeDiscriminator,
                                  ),
                                  style: textTheme.bodyLarge,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          DonorProfileOutlinePanel(
                            scheme: scheme,
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  TextFormField(
                                    controller: _phone,
                                    keyboardType: TextInputType.phone,
                                    textInputAction: TextInputAction.next,
                                    inputFormatters: [TrPhoneInputFormatter()],
                                    validator: (v) =>
                                        DonorProfileFieldValidators.phoneRequired(
                                          l10n,
                                          v,
                                        ),
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    decoration:
                                        fieldDecoration(
                                          label: l10n.donorProfilePhoneLabel,
                                          prefixIcon: Icon(
                                            Icons.phone_outlined,
                                            color: scheme.primary,
                                          ),
                                        ).copyWith(
                                          helperText:
                                              l10n.donorProfilePhoneMaskHint,
                                        ),
                                  ),
                                  const SizedBox(height: 16),
                                  TextFormField(
                                    controller: _address,
                                    textInputAction: TextInputAction.next,
                                    maxLines: 3,
                                    validator: (v) =>
                                        DonorProfileFieldValidators.optionalLength(
                                          l10n,
                                          v,
                                          DonorProfileInputRules
                                              .maxAddressLength,
                                        ),
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    decoration: fieldDecoration(
                                      label: l10n.donorProfileAddressLabel,
                                      prefixIcon: Icon(
                                        Icons.home_outlined,
                                        color: scheme.primary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  TextFormField(
                                    controller: _city,
                                    textInputAction: TextInputAction.next,
                                    validator: (v) =>
                                        DonorProfileFieldValidators.optionalLength(
                                          l10n,
                                          v,
                                          DonorProfileInputRules.maxCityLength,
                                        ),
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    decoration: fieldDecoration(
                                      label: l10n.donorProfileCityLabel,
                                      prefixIcon: Icon(
                                        Icons.location_city_outlined,
                                        color: scheme.primary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  TextFormField(
                                    controller: _country,
                                    textInputAction: isCorporate
                                        ? TextInputAction.next
                                        : TextInputAction.done,
                                    validator: (v) =>
                                        DonorProfileFieldValidators.optionalLength(
                                          l10n,
                                          v,
                                          DonorProfileInputRules
                                              .maxCountryLength,
                                        ),
                                    autovalidateMode:
                                        AutovalidateMode.onUserInteraction,
                                    onFieldSubmitted: isCorporate
                                        ? null
                                        : (_) {
                                            if (!_submitting) {
                                              _submit();
                                            }
                                          },
                                    decoration: fieldDecoration(
                                      label: l10n.donorProfileCountryLabel,
                                      prefixIcon: Icon(
                                        Icons.flag_outlined,
                                        color: scheme.primary,
                                      ),
                                    ),
                                  ),
                                  if (isCorporate) ...[
                                    const SizedBox(height: 16),
                                    TextFormField(
                                      controller: _organization,
                                      textInputAction: TextInputAction.done,
                                      validator: (v) =>
                                          DonorProfileFieldValidators.optionalLength(
                                            l10n,
                                            v,
                                            DonorProfileInputRules
                                                .maxOrganizationLength,
                                          ),
                                      autovalidateMode:
                                          AutovalidateMode.onUserInteraction,
                                      onFieldSubmitted: (_) {
                                        if (!_submitting) {
                                          _submit();
                                        }
                                      },
                                      decoration: fieldDecoration(
                                        label:
                                            l10n.donorProfileOrganizationLabel,
                                        prefixIcon: Icon(
                                          Icons.apartment_outlined,
                                          color: scheme.primary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Material(
                elevation: 6,
                shadowColor: scheme.shadow.withValues(alpha: 0.12),
                color: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _submitting ? null : _submit,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: _submitting
                            ? SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: scheme.onPrimary,
                                ),
                              )
                            : Text(l10n.donorProfileEditSaveButton),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );

    if (widget.forbidExit) {
      return PopScope(canPop: false, child: scaffold);
    }
    return scaffold;
  }
}
