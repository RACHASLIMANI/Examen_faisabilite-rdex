import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../../auth/presentation/providers/session_controller.dart';
import '../../../visites/presentation/providers/visites_providers.dart';
import '../../domain/entities/affaire.dart';
import '../../domain/repositories/affaires_repository.dart';

/// Bridge to the GetIt composition root.
final affairesRepositoryProvider = Provider<AffairesRepository>(
  (ref) => getIt<AffairesRepository>(),
);

/// Rebuilt when the signed-in user changes (no cross-user cache).
final affairesProvider = FutureProvider<List<Affaire>>((ref) {
  ref.watch(currentMatriculeProvider);
  return ref.watch(affairesRepositoryProvider).fetchAll();
});

final affaireProvider = FutureProvider.family<Affaire?, String>((ref, code) {
  ref.watch(currentMatriculeProvider);
  return ref.watch(affairesRepositoryProvider).findByCode(code);
});

enum AffaireFilter { all, withFiches, withoutFiches }

class AffairesQuery {
  const AffairesQuery({this.search = '', this.filter = AffaireFilter.all});

  final String search;
  final AffaireFilter filter;
}

class AffairesQueryController extends Notifier<AffairesQuery> {
  @override
  AffairesQuery build() => const AffairesQuery();

  // ignore: avoid_setters_without_getters
  set search(String value) =>
      state = AffairesQuery(search: value, filter: state.filter);

  // ignore: avoid_setters_without_getters
  set filter(AffaireFilter value) =>
      state = AffairesQuery(search: state.search, filter: value);
}

final affairesQueryProvider =
    NotifierProvider<AffairesQueryController, AffairesQuery>(
  AffairesQueryController.new,
);

/// Number of preliminary visit reports per affair code (reports stored on
/// the device for the signed-in engineer).
final ficheCountByAffaireProvider = Provider<Map<String, int>>((ref) {
  final visites = ref.watch(localVisitesProvider).value ?? const [];
  final counts = <String, int>{};
  for (final v in visites) {
    final code = v.context.affaireCode;
    counts[code] = (counts[code] ?? 0) + 1;
  }
  return counts;
});

final filteredAffairesProvider = Provider<AsyncValue<List<Affaire>>>((ref) {
  final query = ref.watch(affairesQueryProvider);
  final counts = ref.watch(ficheCountByAffaireProvider);
  final q = query.search.trim().toLowerCase();
  return ref.watch(affairesProvider).whenData((affaires) {
    return [
      for (final a in affaires)
        if (_matches(a, q) &&
            switch (query.filter) {
              AffaireFilter.all => true,
              AffaireFilter.withFiches => (counts[a.code] ?? 0) > 0,
              AffaireFilter.withoutFiches => (counts[a.code] ?? 0) == 0,
            })
          a,
    ];
  });
});

bool _matches(Affaire a, String q) =>
    q.isEmpty ||
    a.code.toLowerCase().contains(q) ||
    a.title.toLowerCase().contains(q) ||
    a.agency.toLowerCase().contains(q) ||
    a.sites.any((s) => s.address.toLowerCase().contains(q));
