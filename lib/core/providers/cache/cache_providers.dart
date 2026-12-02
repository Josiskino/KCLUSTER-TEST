import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../cache/cache_store.dart';
import '../preferences/shared_preferences_provider.dart';

part 'cache_providers.g.dart';

@Riverpod(keepAlive: true)
CacheStore cacheStore(Ref ref) =>
    SharedPreferencesCacheStore(ref.watch(sharedPreferencesProvider));
