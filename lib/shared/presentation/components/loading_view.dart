import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';

// Indicador de carga centrado que el lector de pantalla anuncia como "Loading" / "Cargando".
class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(semanticsLabel: context.l10n.loading));
  }
}
