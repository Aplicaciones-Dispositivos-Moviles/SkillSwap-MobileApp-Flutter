import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/presentation/design/app_colors.dart';

// S9 · Mock-up 04b "Cómo ser Verificador": lo que ve quien inició sesión y todavía no es Verificador.
// Se habilita completando su ruta y aprobando la demostración final con 70 o más; no hay examen de ingreso.
class BecomeVerifierView extends StatelessWidget {
  final VoidCallback onCheckAgain;

  const BecomeVerifierView({super.key, required this.onCheckAgain});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final steps = [l10n.becomeVerifierStepPath, l10n.becomeVerifierStepDemonstration, l10n.becomeVerifierStepEnabled];
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      children: [
        const Icon(Icons.verified_user_outlined, size: 48, color: AppColors.primary),
        const SizedBox(height: 16),
        Semantics(header: true, child: Text(l10n.becomeVerifierTitle, style: text.headlineSmall)),
        const SizedBox(height: 8),
        Text(l10n.becomeVerifierIntro, style: text.bodyMedium?.copyWith(color: AppColors.textSecondary)),
        const SizedBox(height: 16),
        for (final (i, step) in steps.indexed)
          // El número y el paso se leen juntos: "1, Completa tu ruta…"
          MergeSemantics(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: AppColors.primaryContainer,
                    child: Text('${i + 1}', style: text.labelLarge?.copyWith(color: AppColors.primary)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(step, style: text.bodyMedium),
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 4),
        Row(
          children: [
            const Icon(Icons.info_outline, size: 18, color: AppColors.textSecondary),
            const SizedBox(width: 8),
            Expanded(
              child: Text(l10n.becomeVerifierNoExam, style: text.bodySmall?.copyWith(color: AppColors.textSecondary)),
            ),
          ],
        ),
        const SizedBox(height: 24),
        OutlinedButton(onPressed: onCheckAgain, child: Text(l10n.checkAgain)),
      ],
    );
  }
}
