import 'package:flutter/services.dart';

import 'bootstrap.dart';
import 'flavors.dart';

Future<void> main() =>
    bootstrap(Flavor.values.byName(appFlavor ?? Flavor.production.name));
