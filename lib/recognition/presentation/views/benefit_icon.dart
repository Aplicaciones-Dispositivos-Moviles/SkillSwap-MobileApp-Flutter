import 'package:flutter/material.dart';

import '../../domain/models/redeemable_benefit.dart';

// Icon of each benefit, shared by the store and its preview in SkillCredits
extension BenefitIcon on RedeemableBenefit {
  IconData get icon => switch (this) {
    RedeemableBenefit.badge => Icons.military_tech_outlined,
    RedeemableBenefit.contributionCertificate => Icons.workspace_premium_outlined,
    RedeemableBenefit.advancedPathUnlock => Icons.alt_route,
    RedeemableBenefit.sponsoredCertification => Icons.verified_outlined,
  };
}
