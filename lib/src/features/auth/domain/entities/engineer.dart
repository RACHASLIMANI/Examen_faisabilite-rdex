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

    /// Directorate. Optional: not part of any known user payload yet, so it
    /// is only displayed when a data source actually provides it.
    String? direction,
  }) = _Engineer;

  factory Engineer.fromJson(Map<String, dynamic> json) =>
      _$EngineerFromJson(json);
}
