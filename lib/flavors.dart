enum Flavor { development, staging, production }

final class FlavorConfig {
  const FlavorConfig(this.flavor);

  final Flavor flavor;

  String get envFile => 'config/env/${flavor.name}.env';

  String get appName => switch (flavor) {
    Flavor.development => 'KCLUSTER Dev',
    Flavor.staging => 'KCLUSTER Stg',
    Flavor.production => 'KCLUSTER',
  };
}
