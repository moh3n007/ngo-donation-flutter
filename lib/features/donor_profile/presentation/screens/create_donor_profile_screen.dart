import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../../../../app/session/app_session_notifier.dart';
import '../../../../core/widgets/app_snackbar.dart';
import '../../domain/donor_profile_input_rules.dart';
import '../../domain/entities/create_donor_profile_params.dart';
import '../../domain/tr_phone_mask.dart';
import '../formatting/tr_phone_input_formatter.dart';
import '../providers/donor_profile_providers.dart';
import '../validation/donor_profile_field_validators.dart';
import '../widgets/donor_profile_screen_decor.dart';

/// Required before entering the main app when the backend has no donor profile.
class CreateDonorProfileScreen extends ConsumerStatefulWidget {
  const CreateDonorProfileScreen({super.key, required this.onProfileCreated});

  /// Called after the profile is created successfully (e.g. refresh session gate).
  final Future<void> Function() onProfileCreated;

  @override
  ConsumerState<CreateDonorProfileScreen> createState() =>
      _CreateDonorProfileScreenState();
}

class _CreateDonorProfileScreenState
    extends ConsumerState<CreateDonorProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _city = TextEditingController();
  final _country = TextEditingController();
  final _organization = TextEditingController();

  int _donorTypeDiscriminator = 1;
  bool _submitting = false;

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
    final isCorporate = _donorTypeDiscriminator == 2;
    final params = CreateDonorProfileParams(
      donorTypeDiscriminator: _donorTypeDiscriminator,
      phoneNumber: TrPhoneMask.digitsForApi(_phone.text),
      address: _trimOrNull(_address.text),
      city: _trimOrNull(_city.text),
      country: _trimOrNull(_country.text),
      organizationName: isCorporate ? _trimOrNull(_organization.text) : null,
    );
    final result = await ref
        .read(createDonorProfileUseCaseProvider)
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
    await widget.onProfileCreated();
  }

  String? _trimOrNull(String value) {
    final t = value.trim();
    return t.isEmpty ? null : t;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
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

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(l10n.donorProfileTitle),
          centerTitle: false,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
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
                              subtitle: l10n.donorProfileSubtitle,
                            ),
                            const SizedBox(height: 20),
                            DonorProfileOutlinePanel(
                              scheme: scheme,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    l10n.donorProfileDonorTypeLabel,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  SegmentedButton<int>(
                                    segments: [
                                      ButtonSegment<int>(
                                        value: 1,
                                        label: Text(
                                          l10n.donorProfileDonorTypeOption1,
                                        ),
                                      ),
                                      ButtonSegment<int>(
                                        value: 2,
                                        label: Text(
                                          l10n.donorProfileDonorTypeOption2,
                                        ),
                                      ),
                                    ],
                                    selected: {_donorTypeDiscriminator},
                                    onSelectionChanged: (Set<int> next) {
                                      setState(() {
                                        _donorTypeDiscriminator = next.first;
                                        if (_donorTypeDiscriminator != 2) {
                                          _organization.clear();
                                        }
                                      });
                                    },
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
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    TextFormField(
                                      controller: _phone,
                                      keyboardType: TextInputType.phone,
                                      textInputAction: TextInputAction.next,
                                      inputFormatters: [
                                        TrPhoneInputFormatter(),
                                      ],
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
                                            DonorProfileInputRules
                                                .maxCityLength,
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
                                      textInputAction:
                                          _donorTypeDiscriminator == 2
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
                                      onFieldSubmitted:
                                          _donorTypeDiscriminator == 2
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
                                    if (_donorTypeDiscriminator == 2) ...[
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
                                          label: l10n
                                              .donorProfileOrganizationLabel,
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FilledButton(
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
                                : Text(l10n.donorProfileSubmitButton),
                          ),
                          const SizedBox(height: 12),
                          FilledButton.tonal(
                            style: FilledButton.styleFrom(
                              foregroundColor: scheme.error,
                              backgroundColor: scheme.errorContainer.withValues(
                                alpha: 0.35,
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            onPressed: _submitting
                                ? null
                                : () {
                                    ref
                                        .read(
                                          appSessionNotifierProvider.notifier,
                                        )
                                        .logout();
                                  },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.logout_rounded,
                                  color: scheme.error,
                                  size: 22,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  l10n.authLogoutTooltip,
                                  style: textTheme.titleSmall?.copyWith(
                                    color: scheme.error,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
