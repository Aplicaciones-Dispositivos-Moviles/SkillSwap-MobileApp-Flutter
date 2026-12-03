import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../l10n/l10n.dart';
import '../../../shared/presentation/design/app_colors.dart';
import '../../application/bloc/session_bloc.dart';

// Inicio de sesión del Verificador (mismo diseño que el login del Estudiante)
class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _username = TextEditingController();
  final _password = TextEditingController();
  bool _showPassword = false;

  @override
  void dispose() {
    _username.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    context.read<SessionBloc>().add(SignInRequested(_username.text, _password.text));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final l10n = context.l10n;

    return BlocConsumer<SessionBloc, SessionState>(
      // Si el login falla (o la sesión venció) se muestra el motivo
      listenWhen: (_, state) => state is Unauthenticated && state.message != null,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text((state as Unauthenticated).message!)));
      },
      builder: (context, state) {
        final loading = state is Authenticating;
        return Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 56, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Image.asset('assets/images/skillswap_logo.png', width: 220, semanticLabel: l10n.logoSemantics),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.verifierRole,
                    textAlign: TextAlign.center,
                    style: text.titleLarge?.copyWith(color: AppColors.primary),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.loginTagline,
                    textAlign: TextAlign.center,
                    style: text.bodyMedium?.copyWith(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 32),
                  Semantics(header: true, child: Text(l10n.loginTitle, style: text.headlineSmall)),
                  const SizedBox(height: 24),
                  // El rótulo y su campo se leen juntos: "Username, text field"
                  MergeSemantics(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(l10n.usernameLabel, style: text.labelLarge),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _username,
                          enabled: !loading,
                          textInputAction: TextInputAction.next,
                          autofillHints: const [AutofillHints.username],
                          decoration: const InputDecoration(prefixIcon: Icon(Icons.person_outline)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  MergeSemantics(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(l10n.passwordLabel, style: text.labelLarge),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _password,
                          enabled: !loading,
                          obscureText: !_showPassword,
                          autofillHints: const [AutofillHints.password],
                          onSubmitted: (_) => _submit(),
                          decoration: const InputDecoration(prefixIcon: Icon(Icons.lock_outline)),
                        ),
                      ],
                    ),
                  ),
                  // Botón fuera del campo para que el lector de pantalla lo anuncie por separado
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => setState(() => _showPassword = !_showPassword),
                      child: Text(
                        _showPassword ? l10n.hidePassword : l10n.showPassword,
                        semanticsLabel: _showPassword ? l10n.hidePasswordSemantics : l10n.showPasswordSemantics,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: loading ? null : _submit,
                    child: Text(loading ? l10n.signingIn : l10n.signIn),
                  ),
                  if (loading)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Semantics(
                        liveRegion: true,
                        child: Text(
                          l10n.serverWakingUp,
                          textAlign: TextAlign.center,
                          style: text.bodySmall?.copyWith(color: AppColors.textSecondary),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
