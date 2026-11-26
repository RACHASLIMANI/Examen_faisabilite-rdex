import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:visite_pre_rdex/src/features/fiches/data/demo/demo_fiches_repository.dart';
import 'package:visite_pre_rdex/src/features/fiches/domain/entities/fiche.dart';
import 'package:visite_pre_rdex/src/features/fiches/presentation/providers/fiche_editor_controller.dart';
import 'package:visite_pre_rdex/src/features/fiches/presentation/providers/fiches_providers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visite_pre_rdex/src/core/config/app_environment.dart';
import 'package:visite_pre_rdex/src/core/config/flavor.dart';
import 'package:visite_pre_rdex/src/core/di/core_providers.dart';

// testWidgets is used only for its fake clock (tester.pump advances time).
void main() {
  late DemoFichesRepository repo;
  late ProviderContainer container;

  ProviderContainer makeContainer() => ProviderContainer.test(
        overrides: [
          demoFichesRepositoryProvider.overrideWithValue(repo),
          appEnvironmentProvider.overrideWithValue(
            const AppEnvironment(flavor: Flavor.dev, demoMode: true),
          ),
        ],
        retry: (_, __) => null,
      );

  Future<String> newDraft(WidgetTester tester) async {
    late String id;
    repo
        .createDraft(
          schemaId: 'test-schema',
          authorName: 'Test',
          emergency: const EmergencyInfo(locationDescription: 'L', reason: 'R'),
        )
        .then((f) => id = f.localId);
    await tester.pump(const Duration(seconds: 1));
    return id;
  }

  Future<ProviderSubscription<Object?>> openEditor(
    WidgetTester tester,
    String id,
  ) async {
    final sub = container.listen(ficheEditorProvider(id), (_, __) {});
    await tester.pump(const Duration(seconds: 1));
    return sub;
  }

  setUp(() {
    repo = DemoFichesRepository();
    container = makeContainer();
  });

  testWidgets('autosaves answers after the debounce delay', (tester) async {
    final id = await newDraft(tester);
    final sub = await openEditor(tester, id);
    final controller = container.read(ficheEditorProvider(id).notifier);

    controller.setValue('observations', 'Fissure');
    expect(
      container.read(ficheEditorProvider(id)).value!.saveStatus,
      SaveStatus.unsaved,
    );

    await tester.pump(const Duration(seconds: 2));
    final saved = repo.snapshot.firstWhere((f) => f.localId == id);
    expect(saved.values['observations'], 'Fissure');
    expect(
      container.read(ficheEditorProvider(id)).value!.saveStatus,
      SaveStatus.saved,
    );
    sub.close();
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('hidden conditional answers are not persisted', (tester) async {
    final id = await newDraft(tester);
    final sub = await openEditor(tester, id);
    container.read(ficheEditorProvider(id).notifier)
      ..setValue('has_defects', true)
      ..setValue('defects_description', 'Fissures')
      ..setValue('has_defects', false);
    await tester.pump(const Duration(seconds: 2));

    final saved = repo.snapshot.firstWhere((f) => f.localId == id);
    expect(saved.values.containsKey('defects_description'), isFalse);
    sub.close();
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('validation is refused while answers are missing', (
    tester,
  ) async {
    final id = await newDraft(tester);
    final sub = await openEditor(tester, id);

    bool? result;
    container
        .read(ficheEditorProvider(id).notifier)
        .validate()
        .then((v) => result = v);
    await tester.pump(const Duration(seconds: 1));

    expect(result, isFalse);
    expect(container.read(ficheEditorProvider(id)).value!.showErrors, isTrue);
    final fiche = repo.snapshot.firstWhere((f) => f.localId == id);
    expect(fiche.status, FicheStatus.draft);
    expect(fiche.syncState, FicheSyncState.localOnly);
    sub.close();
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('a complete fiche is validated and queued for sync', (
    tester,
  ) async {
    final complete = repo.snapshot.firstWhere((f) => f.localId == 'demo-3');
    final id = await newDraft(tester);
    repo.saveDraft(id, complete.values);
    await tester.pump(const Duration(seconds: 1));
    final sub = await openEditor(tester, id);

    bool? result;
    container
        .read(ficheEditorProvider(id).notifier)
        .validate()
        .then((v) => result = v);
    await tester.pump(const Duration(seconds: 2));

    expect(result, isTrue);
    final fiche = repo.snapshot.firstWhere((f) => f.localId == id);
    expect(fiche.status, FicheStatus.validated);
    expect(fiche.syncState, FicheSyncState.pending);
    sub.close();
    await tester.pump(const Duration(milliseconds: 1));
  });

  testWidgets('validated fiches ignore further edits', (tester) async {
    final sub = await openEditor(tester, 'demo-5');
    final before = repo.snapshot.firstWhere((f) => f.localId == 'demo-5');

    container
        .read(ficheEditorProvider('demo-5').notifier)
        .setValue('observations', 'changed');
    await tester.pump(const Duration(seconds: 2));

    final after = repo.snapshot.firstWhere((f) => f.localId == 'demo-5');
    expect(after.values['observations'], before.values['observations']);
    sub.close();
    await tester.pump(const Duration(milliseconds: 1));
  });
}
