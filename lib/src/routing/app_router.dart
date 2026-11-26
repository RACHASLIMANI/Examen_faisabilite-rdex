import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/affaires/presentation/screens/affaire_detail_screen.dart';
import '../features/affaires/presentation/screens/affaires_screen.dart';
import '../features/auth/presentation/providers/session_controller.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/fiches/presentation/screens/emergency_fiche_screen.dart';
import '../features/fiches/presentation/screens/fiche_detail_screen.dart';
import '../features/fiches/presentation/screens/fiche_editor_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/synchronization/presentation/sync_screen.dart';
import '../features/visites/domain/rules/engineer_completeness.dart';
import '../features/visites/presentation/screens/new_visite_screen.dart';
import '../features/visites/presentation/screens/visite_detail_screen.dart';
import '../features/visites/presentation/screens/visite_editor_screen.dart';
import '../features/visites/presentation/screens/visite_pdf_screen.dart';
import '../features/visites/presentation/screens/visites_screen.dart';
import '../middleware/app_route_observer.dart';
import '../shared/widgets/ui/ui_showcase_screen.dart';
import 'app_routes.dart';
import 'app_shell.dart';
import 'global_navigator.dart';

/// Router driven by the session: signed-out users only reach the login
/// screen; signed-in users never see it again until they sign out.
final routerProvider = Provider<GoRouter>((ref) {
  final sessionChanges = ValueNotifier<int>(0);
  ref
    ..listen(sessionProvider, (_, __) => sessionChanges.value++)
    ..onDispose(sessionChanges.dispose);

  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.dashboard,
    observers: <NavigatorObserver>[AppRouteObserver()],
    refreshListenable: sessionChanges,
    redirect: (context, state) {
      final session = ref.read(sessionProvider);
      final signedIn = session.value != null;
      final atLogin = state.matchedLocation == AppRoutes.login;
      if (!signedIn && !atLogin) return AppRoutes.login;
      if (signedIn && atLogin) return AppRoutes.dashboard;
      return null;
    },
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(navigationShell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.affaires,
                builder: (context, state) => const AffairesScreen(),
                routes: [
                  GoRoute(
                    path: ':code',
                    builder: (context, state) => AffaireDetailScreen(
                      code: state.pathParameters['code']!,
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.fiches,
                // "Fiches" = preliminary visit reports (RDEX). The generic D&E
                // demo fiche screens stay reachable by their own routes.
                builder: (context, state) => const VisitesScreen(),
                routes: [
                  GoRoute(
                    path: ':id',
                    builder: (context, state) =>
                        FicheDetailScreen(localId: state.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.sync,
                builder: (context, state) => const SyncScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '${AppRoutes.fiches}/:id/edit',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            FicheEditorScreen(localId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoutes.emergencyFiche,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const EmergencyFicheScreen(),
      ),
      GoRoute(
        path: AppRoutes.visites,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => Scaffold(
          appBar: AppBar(),
          body: const VisitesScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.visiteNew,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const NewVisiteScreen(),
      ),
      GoRoute(
        path: '${AppRoutes.visites}/:id',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            VisiteDetailScreen(localId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '${AppRoutes.visites}/:id/edit',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => VisiteEditorScreen(
          localId: state.pathParameters['id']!,
          reveal: state.extra is CompletenessStep
              ? state.extra! as CompletenessStep
              : null,
        ),
      ),
      GoRoute(
        path: '${AppRoutes.visites}/:id/pdf',
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) =>
            VisitePdfScreen(localId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: AppRoutes.profile,
        parentNavigatorKey: rootNavigatorKey,
        builder: (context, state) => const ProfileScreen(),
      ),
      if (kDebugMode)
        GoRoute(
          path: AppRoutes.uiShowcase,
          builder: (context, state) => const UiShowcaseScreen(),
        ),
    ],
  );
});
