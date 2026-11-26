import 'package:injectable/injectable.dart';

/// The signed-in engineer as seen by the data layer (repositories never
/// depend on presentation state). Updated by the session controller.
@lazySingleton
class SessionScope {
  String? _matricule;
  String? _structureCode;
  bool _offline = false;

  String? get matricule => _matricule;

  /// CDE code of the signed-in engineer (`UserResource.structure.code`).
  String? get structureCode => _structureCode;

  /// Offline session: data sources must not call the server.
  bool get offline => _offline;

  void update({
    required String? matricule,
    required bool offline,
    String? structureCode,
  }) {
    _matricule = matricule;
    _structureCode = structureCode;
    _offline = offline;
  }
}
