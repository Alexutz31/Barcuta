import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:go_router/go_router.dart';

import 'generated/l10n.dart';
import 'home/home_cubit.dart';
import 'home/home_page.dart';
import 'repositories/game_repository.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'constants/app_routes.dart';
import 'lounge/lounge_page.dart';
import 'repositories/name_repository.dart';
import 'repositories/app_state_repository.dart';
import 'services/app_lifecycle_service.dart';
import 'game/phase1/phase1_page.dart';
import 'game/phase2/phase2_page.dart';
import 'game/phase3/phase3_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Load persisted app state to decide initial route
  final persisted = await AppStateRepository().getState();

  runApp(MyApp(initialAppState: persisted));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key, this.initialAppState});

  final AppState? initialAppState;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  AppLifecycleService? _lifecycleService;

  @override
  void initState() {
    super.initState();
    // Initialize lifecycle service after repositories are available
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final lifecycleService = AppLifecycleService(
        appStateRepository: AppStateRepository(),
        gameRepository: GameRepository(firestore: FirebaseFirestore.instance),
      );
      lifecycleService.initialize();
      _lifecycleService = lifecycleService;
    });
  }

  @override
  void dispose() {
    _lifecycleService?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String initialLocation = AppRoutes.home;

    if (widget.initialAppState != null && widget.initialAppState!.gameId != null) {
      final route = widget.initialAppState!.route;
      final gameId = widget.initialAppState!.gameId!;
      final isHost = widget.initialAppState!.isHost;

      if (route == AppRoutes.lounge) {
        initialLocation = '${AppRoutes.lounge}?gameId=$gameId&isHost=$isHost';
      } else if (route == AppRoutes.game) {
        initialLocation = '${AppRoutes.game}?gameId=$gameId';
      } else if (route == AppRoutes.phase2) {
        initialLocation = '${AppRoutes.phase2}?gameId=$gameId';
      }
    }

    final router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => BlocProvider(
            create: (context) => HomeCubit(
              gameRepository: RepositoryProvider.of<GameRepository>(context),
              nameRepository: RepositoryProvider.of<NameRepository>(context),
              appStateRepository: RepositoryProvider.of<AppStateRepository>(context),
            ),
            child: const HomePage(),
          ),
        ),
        GoRoute(
          path: AppRoutes.lounge,
          builder: (context, state) {
            final gameId = state.uri.queryParameters['gameId'] ?? '';
            final isHost = (state.uri.queryParameters['isHost'] ?? 'false') == 'true';
            return LoungePage(gameId: gameId, isHost: isHost);
          },
        ),
        GoRoute(
          path: AppRoutes.game,
          builder: (context, state) {
            final gameId = state.uri.queryParameters['gameId'] ?? '';
            return Phase1Page(gameId: gameId);
          },
        ),
        GoRoute(
          path: AppRoutes.phase2,
          builder: (context, state) {
            final gameId = state.uri.queryParameters['gameId'] ?? '';
            return Phase2Page(gameId: gameId);
          },
        ),
        GoRoute(
          path: AppRoutes.phase3,
          builder: (context, state) {
            final gameId = state.uri.queryParameters['gameId'] ?? '';
            return Phase3Page(gameId: gameId);
          },
        ),
      ],
    );

    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<GameRepository>(
          create: (_) => GameRepository(firestore: FirebaseFirestore.instance),
        ),
        RepositoryProvider<NameRepository>(
          create: (_) => NameRepository(),
        ),
        RepositoryProvider<AppStateRepository>(
          create: (_) => AppStateRepository(),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        onGenerateTitle: (context) => S.of(context).appTitle,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
      ),
    );
  }
}
