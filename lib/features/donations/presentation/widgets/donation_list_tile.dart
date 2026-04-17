import 'package:flutter/material.dart';

import '../../domain/entities/donation_list_item.dart';
import '../models/donation_card_view_model.dart';
import 'donation_activity_card.dart';

/// Donation row for the donations tab list ([DonationActivityCard] + list semantics).
class DonationListTile extends StatelessWidget {
  const DonationListTile({
    super.key,
    required this.item,
    required this.localeName,
    required this.onTap,
  });

  final DonationListItem item;
  final String localeName;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return DonationActivityCard(
      model: DonationCardViewModel.fromListItem(item),
      localeName: localeName,
      onTap: onTap,
      showTrailingChevron: onTap != null,
    );
  }
}
