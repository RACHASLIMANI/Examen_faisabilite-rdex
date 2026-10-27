/// Build flavor. Selected by the entry point (`main_dev.dart`, ...).
enum Flavor {
  dev,
  staging,
  prod;

  /// Environment file bundled for this flavor (see `env/example.env`).
  String get envFile => 'env/$name.env';
}
