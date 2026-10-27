import 'package:visite_pre_rdex/src/design_system/design_system.dart';
import 'package:visite_pre_rdex/src/imports/core_imports.dart';
import 'package:visite_pre_rdex/src/imports/packages_imports.dart';

class App extends ConsumerStatefulWidget {
  const App({super.key});

  @override
  ConsumerState<App> createState() => _AppState();
}

class _AppState extends ConsumerState<App> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => FlutterNativeSplash.remove(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);
    Widget current = MaterialApp.router(
      onGenerateTitle: (_) => 'app.name'.tr(),
      debugShowCheckedModeBanner: false,
      theme: buildDeLightTheme(),
      darkTheme: buildDeDarkTheme(),
      // Light by default: better readability outdoors on construction sites.
      themeMode: ThemeMode.light,
      routerConfig: router,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      builder: (context, child) {
        // Respect the user's text size, but cap it so dense engineering
        // screens stay usable.
        final media = MediaQuery.of(context);
        return MediaQuery(
          data: media.copyWith(
            textScaler: media.textScaler.clamp(maxScaleFactor: 1.3),
          ),
          child: SkeletonWrapper(child: child!),
        );
      },
    );
    current = AppPlatformScope(
      style: AppPlatformStyle.adaptive,
      child: current,
    );
    return ScreenUtilWrapper(child: current);
  }
}
