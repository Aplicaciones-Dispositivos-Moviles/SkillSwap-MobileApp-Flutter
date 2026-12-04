import '../../../l10n/l10n.dart';
import 'wallet.dart';

// Catálogo fijo de la tienda (US32). El backend no tiene un endpoint de catálogo: los costos van aquí
// y deben coincidir con los de POST /api/v1/credit-transactions/redeem. Los textos salen de los ARB (en_US, es_419).
enum RedeemableBenefit {
  badge(apiValue: 'Badge', cost: 200, oncePerUser: true),
  contributionCertificate(apiValue: 'ContributionCertificate', cost: 300),
  advancedPathUnlock(apiValue: 'AdvancedPathUnlock', cost: 500),
  sponsoredCertification(apiValue: 'SponsoredCertification', cost: 1500);

  final String apiValue; // valor que espera el backend en {"item": ...}
  final int cost;
  final bool oncePerUser;

  const RedeemableBenefit({required this.apiValue, required this.cost, this.oncePerUser = false});

  String get title => switch (this) {
        RedeemableBenefit.badge => L10n.current.benefitBadgeTitle,
        RedeemableBenefit.contributionCertificate => L10n.current.benefitCertificateTitle,
        RedeemableBenefit.advancedPathUnlock => L10n.current.benefitAdvancedPathTitle,
        RedeemableBenefit.sponsoredCertification => L10n.current.benefitSponsoredTitle,
      };

  String get description => switch (this) {
        RedeemableBenefit.badge => L10n.current.benefitBadgeDescription,
        RedeemableBenefit.contributionCertificate => L10n.current.benefitCertificateDescription,
        RedeemableBenefit.advancedPathUnlock => L10n.current.benefitAdvancedPathDescription,
        RedeemableBenefit.sponsoredCertification => L10n.current.benefitSponsoredDescription,
      };

  String get successMessage => switch (this) {
        RedeemableBenefit.badge => L10n.current.benefitBadgeSuccess,
        RedeemableBenefit.contributionCertificate => L10n.current.benefitCertificateSuccess,
        RedeemableBenefit.advancedPathUnlock => L10n.current.benefitAdvancedPathSuccess,
        RedeemableBenefit.sponsoredCertification => L10n.current.benefitSponsoredSuccess,
      };

  // Aviso extra antes de confirmar el canje
  String? get confirmNote =>
      this == RedeemableBenefit.contributionCertificate ? L10n.current.benefitCertificateConfirmNote : null;
}

extension RedeemedBenefits on Iterable<CreditTransaction> {
  // Un movimiento de canje trae el beneficio en redemptionItem
  bool hasRedeemed(RedeemableBenefit benefit) => any((t) => t.redemptionItem == benefit.apiValue);
}
