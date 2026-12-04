import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../assessment/application/bloc/cases_bloc.dart';
import '../../../assessment/application/bloc/final_demonstrations_bloc.dart';
import '../../../assessment/presentation/views/cases_view.dart';
import '../../../l10n/l10n.dart';
import '../../../recognition/application/bloc/wallet_bloc.dart';
import '../../../recognition/presentation/views/skillcredits_view.dart';
import '../../../reputation/application/bloc/metrics_bloc.dart';
import '../../../reputation/presentation/views/metrics_view.dart';
import '../../../service_locator.dart';
import '../design/app_colors.dart';

// Navegación del Verificador (barra inferior de los mock-ups 13, 25 y 29).
// La pestaña Métricas solo aparece para el Verificador senior.
class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return MultiBlocProvider(
      providers: [
        BlocProvider<CasesBloc>(create: (_) => getIt<CasesBloc>()..add(const CasesRequested())),
        BlocProvider<FinalDemonstrationsBloc>(
          create: (_) => getIt<FinalDemonstrationsBloc>()..add(const FinalDemonstrationsRequested()),
        ),
        BlocProvider<WalletBloc>(create: (_) => getIt<WalletBloc>()..add(const WalletRequested())),
        BlocProvider<MetricsBloc>(create: (_) => getIt<MetricsBloc>()..add(const MetricsRequested())),
      ],
      child: BlocBuilder<CasesBloc, CasesState>(
        builder: (context, cases) {
          final senior = cases is CasesLoaded && cases.isSenior;
          final pending = cases is CasesLoaded ? cases.pending.length : 0;
          final pages = <Widget>[
            const CasesView(),
            const SkillCreditsView(),
            if (senior) const MetricsView(),
          ];
          final index = _index.clamp(0, pages.length - 1);
          // The badge stays on the Cases tab when it is selected, as in the mock-ups
          Widget casesIcon(IconData icon) => Badge(
                isLabelVisible: pending > 0,
                // El número del badge se anuncia completo en el tooltip ("3 pending cases")
                label: ExcludeSemantics(child: Text('$pending')),
                child: Icon(icon),
              );
          return Scaffold(
            body: IndexedStack(index: index, children: pages),
            bottomNavigationBar: DecoratedBox(
              decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.neutralSurface))),
              child: NavigationBar(
                selectedIndex: index,
                onDestinationSelected: (value) => setState(() => _index = value),
                destinations: [
                  NavigationDestination(
                    icon: casesIcon(Icons.inbox_outlined),
                    selectedIcon: casesIcon(Icons.inbox),
                    label: l10n.navCases,
                    tooltip: pending > 0 ? l10n.pendingCasesTooltip(pending) : l10n.navCases,
                  ),
                  const NavigationDestination(
                    icon: Icon(Icons.toll_outlined),
                    selectedIcon: Icon(Icons.toll),
                    label: 'SkillCredits',
                  ),
                  if (senior)
                    NavigationDestination(
                      icon: const Icon(Icons.insights_outlined),
                      selectedIcon: const Icon(Icons.insights),
                      label: l10n.navMetrics,
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
