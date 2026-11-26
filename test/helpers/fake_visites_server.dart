import 'package:visite_pre_rdex/src/core/network/api_failure.dart';
import 'package:visite_pre_rdex/src/features/visites/data/visites_remote.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/entities/visite.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/repositories/visites_repository.dart';
import 'package:visite_pre_rdex/src/features/visites/domain/rules/engineer_completeness.dart';

/// Scripted server: counts stores (no duplicates allowed), can fail.
class FakeVisitesServer implements VisitesRemote {
  final List<String> calls = [];
  ApiFailure? failure;
  final List<int> _ids = [];
  int _next = 10;

  void _fail() {
    final f = failure;
    if (f != null) throw f;
  }

  int get stores => calls.where((c) => c == 'store').length;

  @override
  Future<CreatePlan> prepareCreate(VisiteDraft v) async {
    calls.add('plan');
    _fail();
    return (newVersion: false, knownIds: List<int>.of(_ids));
  }

  @override
  Future<void> store(VisiteDraft v, {required bool newVersion}) async {
    calls.add('store');
    _fail();
    _ids.add(_next++);
  }

  @override
  Future<RemoteVisiteRef?> findCreated(VisiteDraft v, List<int> known) async {
    final fresh = _ids.where((id) => !known.contains(id)).toList();
    return fresh.isEmpty
        ? null
        : (id: fresh.single, encryptId: 'e${fresh.single}', numeroVisite: 1);
  }

  @override
  Future<void> update(VisiteDraft v) async {
    calls.add('update');
    _fail();
  }

  @override
  Future<CompletenessStep?> validateEngineer(String e) async {
    calls.add('validate');
    _fail();
    return null;
  }

  @override
  Future<VisiteStatus> serverStatus(String e) async => VisiteStatus.brouillon;

  @override
  Future<void> delete(String e) async {}

  @override
  Future<VisiteDraft> download(
    VisiteSummary s, {
    required String localId,
    required DateTime now,
  }) =>
      throw UnimplementedError();

  @override
  Future<VisiteExistence> existence(String a, String s) async =>
      const VisiteExistence(exists: false);

  @override
  Future<VisitePage> fetchPage({
    required int page,
    required String search,
    required VisiteFilter filter,
  }) async =>
      const VisitePage(items: [], page: 1, lastPage: 1, total: 0);

  @override
  Future<VisitePrefill> prefill(String a, String s) async =>
      const VisitePrefill();
}
