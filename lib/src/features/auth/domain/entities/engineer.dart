import 'package:freezed_annotation/freezed_annotation.dart';

part 'engineer.freezed.dart';
part 'engineer.g.dart';

/// The authenticated CTC engineer.
@freezed
abstract class Engineer with _$Engineer {
  const factory Engineer({
    required String matricule,
    required String fullName,
    required String structure,
    required String role,

    /// Agency / CDE code (`UserResource.structure.code`).
    String? structureCode,

    /// Directorate. Optional: not part of any known user payload yet, so it
    /// is only displayed when a data source actually provides it.
    String? direction,

    /// Signed in with the local verifier ("Se connecter hors ligne"): no
    /// authenticated request is made during this session.
    @Default(false) bool offline,
  }) = _Engineer;

  factory Engineer.fromJson(Map<String, dynamic> json) =>
      _$EngineerFromJson(json);
}
