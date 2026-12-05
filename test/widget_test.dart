import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kcluster/app.dart';
import 'package:kcluster/bootstrap.dart';
import 'package:kcluster/config/router/app_router.dart';
import 'package:kcluster/core/l10n/generated/app_localizations_en.dart';
import 'package:kcluster/core/l10n/generated/app_localizations_fr.dart';
import 'package:kcluster/core/platform/app_platform.dart';
import 'package:kcluster/core/platform/platform_ui_provider.dart';
import 'package:kcluster/core/providers/config/flavor_provider.dart';
import 'package:kcluster/core/providers/interventions/intervention_providers.dart';
import 'package:kcluster/core/providers/preferences/shared_preferences_provider.dart';
import 'package:kcluster/domain/entities/interventions/intervention.dart';
import 'package:kcluster/flavors.dart';
import 'package:kcluster/presentation/widgets/common/android_bottom_tab_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences preferences;
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    preferences = await SharedPreferences.getInstance();
  });

  final emptyFeed = interventionFeedProvider.overrideWith(
    (ref) =>
        Stream.value(const InterventionFeed(items: [], isFromCache: false)),
  );

  for (final platform in [AppPlatform.android, AppPlatform.ios]) {
    testWidgets('opens the home route on ${platform.name}', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            emptyFeed,
            sharedPreferencesProvider.overrideWithValue(preferences),
            appPlatformProvider.overrideWithValue(platform),
          ],
          child: const KclusterApp(),
        ),
      );
      await tester.pumpAndSettle();

      final scaffold = platform == AppPlatform.ios
          ? CupertinoPageScaffold
          : Scaffold;
      expect(find.byType(scaffold), findsOneWidget);
      expect(find.text('KCLUSTER'), findsOneWidget);
    });

    testWidgets('adapts the app bar title on ${platform.name}', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(320, 640);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(
        tester.binding.platformDispatcher.clearPlatformBrightnessTestValue,
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            emptyFeed,
            sharedPreferencesProvider.overrideWithValue(preferences),
            appPlatformProvider.overrideWithValue(platform),
          ],
          child: const KclusterApp(),
        ),
      );
      await tester.pumpAndSettle();

      final title = find.text('KCLUSTER');
      TextStyle? titleStyle() => tester.widget<Text>(title).style;
      expect(titleStyle()?.color, Colors.black);
      expect(titleStyle()?.fontFamily, 'Bricolage Grotesque');
      expect(titleStyle()?.fontSize, 16);

      tester.view.physicalSize = const Size(600, 640);
      await tester.pumpAndSettle();
      expect(titleStyle()?.fontSize, 17);

      tester.binding.platformDispatcher.platformBrightnessTestValue =
          Brightness.dark;
      await tester.pumpAndSettle();
      expect(titleStyle()?.color, Colors.white);
    });

    testWidgets(
      'follows the system locale and restores language on ${platform.name}',
      (tester) async {
        tester.binding.platformDispatcher.localesTestValue = const [
          Locale('fr', 'TG'),
        ];
        addTearDown(tester.binding.platformDispatcher.clearLocalesTestValue);
        final french = AppLocalizationsFr();
        final english = AppLocalizationsEn();

        Widget app() => ProviderScope(
          overrides: [
            emptyFeed,
            sharedPreferencesProvider.overrideWithValue(preferences),
            appPlatformProvider.overrideWithValue(platform),
          ],
          child: const KclusterApp(),
        );

        Future<void> chooseLanguage(String tooltip, String language) async {
          await tester.tap(find.byTooltip(tooltip));
          await tester.pumpAndSettle();
          await tester.tap(find.text(language));
          await tester.pumpAndSettle();
        }

        await tester.pumpWidget(app());
        await tester.pumpAndSettle();
        expect(find.text(french.technician), findsOneWidget);
        expect(find.text(french.mapTab), findsOneWidget);

        await chooseLanguage(french.language, french.languageEnglish);
        expect(find.text(english.technician), findsOneWidget);
        expect(find.text(english.mapTab), findsOneWidget);

        await tester.pumpWidget(const SizedBox.shrink());
        await preferences.reload();
        await tester.pumpWidget(app());
        await tester.pumpAndSettle();
        expect(find.text(english.technician), findsOneWidget);

        await chooseLanguage(english.language, english.languageFrench);
        await tester.tap(find.text(french.manager));
        await tester.pumpAndSettle();
        expect(find.text(french.operationsOverview), findsOneWidget);
        expect(find.text(french.statusBreakdown), findsOneWidget);
        expect(find.text(french.confirmedInterventions(0, 0)), findsOneWidget);
      },
    );

    testWidgets(
      'keeps workspace navigation in the bottom bar on ${platform.name}',
      (tester) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              emptyFeed,
              sharedPreferencesProvider.overrideWithValue(preferences),
              appPlatformProvider.overrideWithValue(platform),
            ],
            child: const KclusterApp(),
          ),
        );
        await tester.pumpAndSettle();

        final roles = find.byType(CupertinoSlidingSegmentedControl<int>);
        expect(roles, findsOneWidget);
        if (platform == AppPlatform.android) {
          expect(
            tester
                .widget<CupertinoSlidingSegmentedControl<int>>(roles)
                .thumbColor,
            const Color(0xFF6F52ED),
          );
          expect(find.byType(NavigationBar), findsNothing);
        }

        final tabBar = find.byType(
          platform == AppPlatform.ios ? CupertinoTabBar : AndroidBottomTabBar,
        );
        expect(tabBar, findsOneWidget);
        Finder tab(String label) =>
            find.descendant(of: tabBar, matching: find.text(label));

        expect(tab('List'), findsOneWidget);
        await tester.tap(tab('Map'));
        await tester.pumpAndSettle();
        if (platform == AppPlatform.android) {
          expect(
            tester.widget<AndroidBottomTabBar>(tabBar).navigation.selectedIndex,
            1,
          );
        }

        await tester.tap(find.text('Manager'));
        await tester.pumpAndSettle();
        expect(tab('Overview'), findsOneWidget);
        expect(find.text('Status breakdown'), findsOneWidget);

        await tester.tap(tab('Map'));
        await tester.pumpAndSettle();
        expect(find.text('No interventions yet'), findsOneWidget);
      },
    );
  }

  testWidgets('shows a fallback for an unknown route', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          emptyFeed,
          sharedPreferencesProvider.overrideWithValue(preferences),
        ],
        child: const KclusterApp(),
      ),
    );
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(KclusterApp));
    final container = ProviderScope.containerOf(context);

    container.read(appRouterProvider).go('/missing');
    await tester.pumpAndSettle();

    expect(find.text('Page not found'), findsOneWidget);
  });

  testWidgets('bootstraps the selected flavor with shared preferences', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'test_value': 'ready'});
    final scopedApp = await createApp(Flavor.development) as ProviderScope;
    await tester.pumpWidget(
      ProviderScope(
        overrides: [...scopedApp.overrides, emptyFeed],
        child: scopedApp.child,
      ),
    );
    await tester.pumpAndSettle();

    final context = tester.element(find.byType(KclusterApp));
    final container = ProviderScope.containerOf(context);
    final preferences = container.read(sharedPreferencesProvider);

    expect(container.read(flavorConfigProvider).flavor, Flavor.development);
    expect(preferences.getString('test_value'), 'ready');
    expect(find.text('KCLUSTER Dev'), findsOneWidget);
  });
}
