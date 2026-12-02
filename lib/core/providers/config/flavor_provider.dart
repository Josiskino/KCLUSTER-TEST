import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../flavors.dart';

part 'flavor_provider.g.dart';

@Riverpod(keepAlive: true)
FlavorConfig flavorConfig(Ref ref) => const FlavorConfig(Flavor.production);
