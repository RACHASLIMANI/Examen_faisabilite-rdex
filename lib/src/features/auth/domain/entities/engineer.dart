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
  }) = _Engineer;

  factory Engineer.fromJson(Map<String, dynamic> json) =>
      _$EngineerFromJson(json);
}
