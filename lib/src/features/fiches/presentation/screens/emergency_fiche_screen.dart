import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/design_system.dart';
import '../../../../routing/app_routes.dart';
import '../../../auth/presentation/providers/session_controller.dart';
import '../../domain/entities/fiche.dart';
import '../providers/fiche_editor_controller.dart';

/// Creates a fiche without an affair / construction reference.
class EmergencyFicheScreen extends ConsumerStatefulWidget {
  const EmergencyFicheScreen({super.key});

  @override
  ConsumerState<EmergencyFicheScreen> createState() =>
      _EmergencyFicheScreenState();
}

class _EmergencyFicheScreenState extends ConsumerState<EmergencyFicheScreen> {
  final _formKey = GlobalKey<FormState>();
  final _location = TextEditingController();
  final _reason = TextEditingController();

  @override
  void dispose() {
    _location.dispose();
    _reason.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final engineer = ref.read(sessionProvider).value;
    final localId = await ref.read(ficheCreationProvider.notifier).create(
          authorName: engineer?.fullName ?? '',
          emergency: EmergencyInfo(
            locationDescription: _location.text.trim(),
            reason: _reason.text.trim(),
          ),
        );
    if (mounted) context.pushReplacement(AppRoutes.ficheEdit(localId));
  }

  @override
  Widget build(BuildContext context) {
    final creating = ref.watch(ficheCreationProvider);
    final text = Theme.of(context).textTheme;
    String? required(String? v) =>
        (v == null || v.trim().isEmpty) ? 'form.required_error'.tr() : null;

    return Scaffold(
      appBar: AppBar(title: Text('fiche.new_emergency'.tr())),
      body: Form(
        key: _formKey,
        child: DePageBody(
          children: [
            DeInfoBanner(
              tone: DeToneKind.danger,
              icon: Icons.bolt_rounded,
              title: 'emergency.banner_title'.tr(),
              message: 'emergency.banner_message'.tr(),
            ),
            const SizedBox(height: DeSpace.xl),
            DeCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('${'emergency.location'.tr()} *',
                      style: text.labelLarge),
                  const SizedBox(height: DeSpace.sm),
                  TextFormField(
                    controller: _location,
                    minLines: 2,
                    maxLines: 4,
                    validator: required,
                    decoration: InputDecoration(
                      hintText: 'emergency.location_hint'.tr(),
                    ),
                  ),
                  const SizedBox(height: DeSpace.xl),
                  Text('${'emergency.reason'.tr()} *', style: text.labelLarge),
                  const SizedBox(height: DeSpace.sm),
                  TextFormField(
                    controller: _reason,
                    minLines: 2,
                    maxLines: 4,
                    validator: required,
                    decoration: InputDecoration(
                      hintText: 'emergency.reason_hint'.tr(),
                    ),
                  ),
                  const SizedBox(height: DeSpace.xl),
                  Text('emergency.gps'.tr(), style: text.labelLarge),
                  const SizedBox(height: DeSpace.sm),
                  OutlinedButton.icon(
                    onPressed: null,
                    icon: const Icon(Icons.my_location_rounded),
                    label: Text('emergency.gps_pending'.tr()),
                  ),
                ],
              ),
            ),
            const SizedBox(height: DeSpace.lg),
            DeInfoBanner(
              icon: Icons.link_rounded,
              message: 'emergency.link_later'.tr(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: DeBottomActionBar(
        children: [
          Expanded(
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              onPressed: creating ? null : _create,
              icon: const Icon(Icons.bolt_rounded),
              label: Text('emergency.create'.tr()),
            ),
          ),
        ],
      ),
    );
  }
}
