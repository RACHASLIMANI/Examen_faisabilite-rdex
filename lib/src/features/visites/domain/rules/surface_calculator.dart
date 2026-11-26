import '../entities/visite.dart';

/// Surface computation of the preliminary visit annex.
///
/// Follows `VisitePreliminaireController::imprimer` (the total printed by the
/// backend). User decision 2026-11-02: the same formula is used for every
/// row AND the total, so the mobile report is internally consistent. The
/// backend template prints rows with `h × 0.5` / `h × 1.2` instead — a
/// known backend inconsistency.
abstract final class SurfaceCalculator {
  static double rowSurface(VisiteBloc bloc) {
    final nb = parseNumber(bloc.nombreBloc);
    final emprise = parseNumber(bloc.emprise);
    final hauteur = parseNumber(bloc.niveauBloc);
    if (bloc.typeBloc == BlocTypes.batiment) return nb * emprise * hauteur;
    return switch (bloc.typeAutreOuvrage) {
      BlocTypes.lineaire => nb * emprise * hauteur,
      BlocTypes.hauteurUniforme => nb * emprise * (hauteur / 0.5),
      BlocTypes.hauteurVariable => nb * emprise * (hauteur / 1.2),
      BlocTypes.reseau => nb * emprise * (hauteur / 0.5),
      _ => 0,
    };
  }

  /// Rounded to 2 decimals like the backend (`round(..., 2)`).
  static double totalSurface(List<VisiteBloc> blocs) =>
      round2(blocs.fold<double>(0, (sum, b) => sum + rowSurface(b)));

  /// "Nbre Blocs" = sum of `nb_bloc_ou_ouvrage` (integer cast).
  static int totalNombreBloc(List<VisiteBloc> blocs) =>
      blocs.fold<int>(0, (sum, b) => sum + parseNumber(b.nombreBloc).toInt());

  /// Designations joined with ", " (backend `implode(', ')`).
  static String designations(List<VisiteBloc> blocs) => [
        for (final b in blocs)
          if (b.designation.trim().isNotEmpty) b.designation.trim(),
      ].join(', ');

  static double round2(double value) => (value * 100).roundToDouble() / 100;

  /// Accepts "12,5" and "12.5"; anything unparsable counts as 0 (PHP
  /// `(float)` cast of an empty value).
  static double parseNumber(String raw) =>
      double.tryParse(normalizeNumber(raw)) ?? 0;

  /// Text sent to the server: decimal point, no spaces, so the backend
  /// `(float)` cast reads the full value ("12,5" would be read as 12).
  static String normalizeNumber(String raw) =>
      raw.trim().replaceAll(' ', '').replaceAll(',', '.');

  /// French display: "1 234,56" (no decimals when they are zero).
  static String format(double value) {
    final fixed = round2(value).toStringAsFixed(2);
    final negative = fixed.startsWith('-');
    final parts = (negative ? fixed.substring(1) : fixed).split('.');
    final digits = parts[0];
    final buffer = StringBuffer(negative ? '-' : '');
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }
    if (parts[1] != '00') buffer.write(',${parts[1]}');
    return buffer.toString();
  }
}
