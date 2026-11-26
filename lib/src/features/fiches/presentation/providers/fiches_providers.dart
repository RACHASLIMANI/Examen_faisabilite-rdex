import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/forms/form_schema.dart';
import '../../data/demo/demo_fiches_repository.dart';
import '../../data/demo/demo_form_schema.dart';
import '../../domain/entities/fiche.dart';
import '../../domain/repositories/fiches_repository.dart';

/// Concrete demo instance (GetIt singleton), shared with the demo
/// synchronization. Tests override this provider with a fresh instance.
final demoFichesRepositoryProvider = Provider<DemoFichesRepository>(
  (ref) => getIt<DemoFichesRepository>(),
);

/// Demo: the shared demo instance (overridable in tests). Live: the
/// implementation registered for the `live` environment.
final fichesRepositoryProvider = Provider<FichesRepository>(
  (ref) => ref.watch(appEnvironmentProvider).demoMode
      ? ref.watch(demoFichesRepositoryProvider)
      : getIt<FichesRepository>(),
);

/// Schema used for new fiches. TEST schema until the official form exists.
final activeSchemaProvider = Provider<FormSchema>((ref) => demoTestSchema);

final fichesProvider = StreamProvider<List<Fiche>>(
  (ref) => ref.watch(fichesRepositoryProvider).watchAll(),
);

final ficheProvider = Provider.family<AsyncValue<Fiche?>, String>((ref, id) {
  return ref.watch(fichesProvider).whenData((fiches) {
    for (final fiche in fiches) {
      if (fiche.localId == id) return fiche;
    }
    return null;
  });
});

enum FicheFilter { all, drafts, validated, toSync, emergency }

class FichesQuery {
  const FichesQuery({this.search = '', this.filter = FicheFilter.all});

  final String search;
  final FicheFilter filter;
}

class FichesQueryController extends Notifier<FichesQuery> {
  @override
  FichesQuery build() => const FichesQuery();

  // ignore: avoid_setters_without_getters
  set search(String value) =>
      state = FichesQuery(search: value, filter: state.filter);

  // ignore: avoid_setters_without_getters
  set filter(FicheFilter value) =>
      state = FichesQuery(search: state.search, filter: value);
}

final fichesQueryProvider =
    NotifierProvider<FichesQueryController, FichesQuery>(
  FichesQueryController.new,
);

bool matchesFilter(Fiche fiche, FicheFilter filter) => switch (filter) {
      FicheFilter.all => true,
      FicheFilter.drafts => fiche.status == FicheStatus.draft,
      FicheFilter.validated => fiche.status == FicheStatus.validated,
      FicheFilter.toSync => fiche.syncState == FicheSyncState.pending ||
          fiche.syncState == FicheSyncState.failed,
      FicheFilter.emergency => fiche.isEmergency,
    };

bool _matchesSearch(Fiche fiche, String query) {
  if (query.isEmpty) return true;
  final q = query.toLowerCase();
  return [
    fiche.reference,
    fiche.context?.affaireCode,
    fiche.context?.affaireTitle,
    fiche.context?.siteAddress,
    fiche.emergency?.locationDescription,
  ].any((v) => v != null && v.toLowerCase().contains(q));
}

final filteredFichesProvider = Provider<AsyncValue<List<Fiche>>>((ref) {
  final query = ref.watch(fichesQueryProvider);
  return ref.watch(fichesProvider).whenData(
        (fiches) => [
          for (final f in fiches)
            if (matchesFilter(f, query.filter) &&
                _matchesSearch(f, query.search.trim()))
              f,
        ],
      );
});

/// Fiches attached to one affair (affair detail screen).
final fichesForAffaireProvider =
    Provider.family<AsyncValue<List<Fiche>>, String>((ref, code) {
  return ref.watch(fichesProvider).whenData(
        (fiches) => [
          for (final f in fiches)
            if (f.context?.affaireCode == code) f,
        ],
      );
});
