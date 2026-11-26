import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/connectivity/connectivity_controller.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../design_system/design_system.dart';
import '../../domain/repositories/auth_repository.dart';
import '../providers/session_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _matricule = TextEditingController();
  final _password = TextEditingController();
  bool _obscure = true;

  /// "Se connecter hors ligne": local verifier only, no network call.
  bool _offline = false;

  @override
  void dispose() {
    _matricule.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    FocusScope.of(context).unfocus();
    ref.read(sessionProvider.notifier).signIn(
          matricule: _matricule.text,
          password: _password.text,
          offline: _offline,
        );
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionProvider);
    final loading = session.isLoading;
    final error = session.error;
    final expired = ref.watch(sessionExpiredProvider);
    final env = ref.watch(appEnvironmentProvider);
    final online = ref.watch(connectivityProvider);
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;

    final form = Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: DeSpace.xs,
            children: [
              if (!env.isProduction) DeDemoTag(env.flavor.name.toUpperCase()),
              if (env.demoMode) DeDemoTag('demo.tag'.tr()),
            ],
          ),
          const SizedBox(height: DeSpace.lg),
          Text('auth.title'.tr(), style: text.headlineSmall),
          const SizedBox(height: DeSpace.xs),
          Text(
            'auth.subtitle'.tr(),
            style: text.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: DeSpace.xxl),
          if (expired && error == null) ...[
            DeInfoBanner(
              tone: DeToneKind.warning,
              icon: Icons.lock_clock_outlined,
              message: 'auth.error_session_expired'.tr(),
            ),
            const SizedBox(height: DeSpace.lg),
          ],
          if (error != null) ...[
            DeInfoBanner(
              tone: DeToneKind.danger,
              icon: Icons.error_outline_rounded,
              message: error is AuthException
                  ? error.messageKey.tr()
                  : 'auth.error_generic'.tr(),
            ),
            const SizedBox(height: DeSpace.lg),
          ],
          Text('auth.matricule'.tr(), style: text.labelLarge),
          const SizedBox(height: DeSpace.sm),
          TextFormField(
            controller: _matricule,
            enabled: !loading,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.username],
            decoration: InputDecoration(
              hintText: 'auth.matricule_hint'.tr(),
              prefixIcon: const Icon(Icons.badge_outlined),
            ),
            validator: (v) => (v == null || v.trim().isEmpty)
                ? 'auth.matricule_required'.tr()
                : null,
          ),
          const SizedBox(height: DeSpace.lg),
          Text('auth.password'.tr(), style: text.labelLarge),
          const SizedBox(height: DeSpace.sm),
          TextFormField(
            controller: _password,
            enabled: !loading,
            obscureText: _obscure,
            autofillHints: const [AutofillHints.password],
            onFieldSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              prefixIcon: const Icon(Icons.lock_outline_rounded),
              suffixIcon: IconButton(
                tooltip: _obscure
                    ? 'auth.show_password'.tr()
                    : 'auth.hide_password'.tr(),
                onPressed: () => setState(() => _obscure = !_obscure),
                icon: Icon(
                  _obscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ),
            validator: (v) =>
                (v == null || v.isEmpty) ? 'auth.password_required'.tr() : null,
          ),
          const SizedBox(height: DeSpace.md),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            controlAffinity: ListTileControlAffinity.leading,
            value: _offline,
            onChanged:
                loading ? null : (v) => setState(() => _offline = v ?? false),
            title: Text('auth.offline_checkbox'.tr()),
            subtitle: Text(
              'auth.offline_checkbox_hint'.tr(),
              style: text.bodySmall,
            ),
          ),
          if (!online && !_offline) ...[
            const SizedBox(height: DeSpace.sm),
            DeInfoBanner(
              tone: DeToneKind.warning,
              icon: Icons.cloud_off_rounded,
              message: 'auth.no_network_hint'.tr(),
            ),
          ],
          const SizedBox(height: DeSpace.lg),
          FilledButton(
            onPressed: loading ? null : _submit,
            child: loading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: scheme.onPrimary,
                    ),
                  )
                : Text(
                    (_offline ? 'auth.sign_in_offline' : 'auth.sign_in').tr(),
                  ),
          ),
          const SizedBox(height: DeSpace.lg),
          DeInfoBanner(
            icon: _offline ? Icons.wifi_off_rounded : Icons.cloud_outlined,
            message: env.demoMode
                ? 'auth.offline_note'.tr()
                : (_offline ? 'auth.offline_mode_note' : 'auth.live_note').tr(),
          ),
        ],
      ),
    );

    final formPane = Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(DeSpace.xxl),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: AutofillGroup(child: form),
        ),
      ),
    );

    return Scaffold(
      body: SafeArea(
        child: context.isCompact
            ? formPane
            : Row(
                children: [
                  const Expanded(child: _BrandPanel()),
                  Expanded(child: formPane),
                ],
              ),
      ),
    );
  }
}

/// Left panel of the original layout, on a light construction photo
/// (Unsplash licence, assets/images/LICENSE-login.txt), slightly blurred
/// under a soft light blue overlay so the text stays readable.
class _BrandPanel extends StatelessWidget {
  const _BrandPanel();

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final radius = BorderRadius.circular(DeRadius.dialog);
    return Container(
      margin: const EdgeInsets.all(DeSpace.lg),
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withValues(alpha: 0.10),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
              child: Image.asset(
                'assets/images/login_bg.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const ColoredBox(color: DePalette.accentSoft),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    scheme.primaryContainer.withValues(alpha: 0.62),
                    scheme.primaryContainer.withValues(alpha: 0.90),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(DeSpace.xxxl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: scheme.primary,
                      borderRadius: DeRadius.controlAll,
                    ),
                    child: Text(
                      'D&E',
                      style: text.labelLarge?.copyWith(color: scheme.onPrimary),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'app.name'.tr(),
                    style:
                        text.headlineMedium?.copyWith(color: scheme.onSurface),
                  ),
                  const SizedBox(height: DeSpace.md),
                  Text(
                    'auth.brand_tagline'.tr(),
                    style: text.bodyLarge
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                  const SizedBox(height: DeSpace.xxl),
                  for (final key in const [
                    'auth.brand_point_offline',
                    'auth.brand_point_sync',
                    'auth.brand_point_reports',
                  ])
                    Padding(
                      padding: const EdgeInsets.only(bottom: DeSpace.md),
                      child: Row(
                        children: [
                          Icon(
                            Icons.check_circle_outline,
                            color: scheme.primary,
                            size: 20,
                          ),
                          const SizedBox(width: DeSpace.md),
                          Expanded(
                            child: Text(
                              key.tr(),
                              style: text.bodyMedium
                                  ?.copyWith(color: scheme.onSurface),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
