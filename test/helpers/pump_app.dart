import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:visite_pre_rdex/src/app.dart';
import 'package:visite_pre_rdex/src/core/config/app_environment.dart';
import 'package:visite_pre_rdex/src/core/config/flavor.dart';
import 'package:visite_pre_rdex/src/core/di/injection.dart';
import 'package:visite_pre_rdex/src/features/visites/data/local/visite_local_store.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const phoneSize = Size(390, 844);
const tabletSize = Size(1280, 800);

const testEnvironment = AppEnvironment(flavor: Flavor.dev, demoMode: true);

/// Pumps the whole app (router, theme, localization) at a given window size.
Future<void> pumpApp(
  WidgetTester tester, {
  Size size = phoneSize,
  Locale locale = const Locale('fr'),
  double textScale = 1,
}) async {
  SharedPreferences.setMockInitialValues({});
  EasyLocalization.logger.enableBuildModes = [];
  await EasyLocalization.ensureInitialized();

  // Fresh dependency graph per test (demo repositories are singletons).
  await getIt.reset();
  await configureDependencies(testEnvironment);
  addTearDown(getIt.reset);
  // path_provider has no plugin in widget tests (its call never answers):
  // reports' photos and legacy drafts use a temporary folder instead.
  final documents = Directory.systemTemp.createTempSync('rdex_test');
  addTearDown(() => documents.deleteSync(recursive: true));
  getIt
    ..unregister<VisitesDirectory>()
    ..registerSingleton<VisitesDirectory>(_TempVisitesDirectory(documents));

  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

  // easy_localization loads translations with real async I/O: build the tree
  // inside runAsync so the localization delegate can complete.
  await tester.runAsync(() async {
    await tester.pumpWidget(_app(locale));
    await Future<void>.delayed(const Duration(milliseconds: 200));
  });
  for (var i = 0; i < 40 && find.byType(Scaffold).evaluate().isEmpty; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
  }
  await settle(tester);
}

Widget _app(Locale locale) => EasyLocalization(
      supportedLocales: const [
        Locale('en'),
        Locale('es'),
        Locale('fr'),
        Locale('ar'),
      ],
      path: 'assets/translations',
      startLocale: locale,
      fallbackLocale: const Locale('fr'),
      saveLocale: false,
      child: ProviderScope(retry: (_, __) => null, child: const App()),
    );

/// Advances time without waiting for infinite animations (skeletons).
Future<void> settle(WidgetTester tester, [int steps = 20]) async {
  for (var i = 0; i < steps; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> signIn(WidgetTester tester) async {
  await tester.enterText(find.byType(TextFormField).at(0), '012345');
  await tester.enterText(find.byType(TextFormField).at(1), 'secret');
  await tester.tap(find.byType(FilledButton));
  await settle(tester);
}

class _TempVisitesDirectory implements VisitesDirectory {
  _TempVisitesDirectory(this.dir);

  final Directory dir;

  @override
  Future<Directory> resolve() async => dir;
}
