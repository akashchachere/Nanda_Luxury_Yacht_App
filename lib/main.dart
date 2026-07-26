import 'package:flutter/material.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:provider/provider.dart';
import 'auth/firebase_auth/firebase_user_provider.dart';
import 'auth/firebase_auth/auth_util.dart';

import 'backend/firebase/firebase_config.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'index.dart';

void main() async {
  debugPrint('[startup] main started');
  WidgetsFlutterBinding.ensureInitialized();
  GoRouter.optionURLReflectsImperativeAPIs = true;
  usePathUrlStrategy();

  await initFirebase();
  debugPrint('[startup] Firebase initialized');

  // FlutterFlow pages access FFAppState with context.watch/read. The state
  // object is a singleton, so provide that same instance above every route.
  runApp(
    ChangeNotifierProvider<FFAppState>.value(
      value: FFAppState(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  // This widget is the root of your application.
  @override
  State<MyApp> createState() => _MyAppState();

  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;
  late final VoidCallback _routerRefreshLogListener;
  late final VoidCallback _routerDelegateLogListener;
  String getRoute([RouteMatchBase? routeMatch]) {
    final RouteMatchBase lastMatch =
        routeMatch ?? _router.routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : _router.routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }

  List<String> getRouteStack() =>
      _router.routerDelegate.currentConfiguration.matches
          .map((e) => getRoute(e))
          .toList();

  late Stream<BaseAuthUser> userStream;

  final authUserSub = authenticatedUserStream.listen((_) {});

  @override
  void initState() {
    super.initState();

    _appStateNotifier = AppStateNotifier.instance;
    debugPrint(
      '[startup] AppState initialized: '
      'notifier=${identityHashCode(_appStateNotifier)}',
    );
    _routerRefreshLogListener = () => debugPrint(
          '[startup] router refreshListenable fired: '
          'notifier=${identityHashCode(_appStateNotifier)}, '
          'loading = ${_appStateNotifier.loading}',
        );
    _appStateNotifier.addListener(_routerRefreshLogListener);
    _router = createRouter(_appStateNotifier);
    _routerDelegateLogListener = () => debugPrint(
          '[startup] routerDelegate notified: '
          'loading = ${_appStateNotifier.loading}',
        );
    _router.routerDelegate.addListener(_routerDelegateLogListener);
    userStream = nandaLuxuryYachtsFirebaseUserStream()
      ..listen((user) {
        debugPrint('[startup] auth state received: uid=${user.uid ?? 'null'}, loggedIn=${user.loggedIn}');
        _appStateNotifier.update(user);
      });
    jwtTokenStream.listen((_) {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      debugPrint('[startup] Splash started');
      Future.delayed(const Duration(milliseconds: 2), () {
        if (!mounted) {
          return;
        }
        debugPrint('[startup] Splash finished');
        _appStateNotifier.stopShowingSplashImage();
      });
    });
  }

  @override
  void dispose() {
    authUserSub.cancel();
    _appStateNotifier.removeListener(_routerRefreshLogListener);
    _router.routerDelegate.removeListener(_routerDelegateLogListener);

    super.dispose();
  }

  void setThemeMode(ThemeMode mode) => safeSetState(() {
        _themeMode = mode;
      });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _appStateNotifier,
      builder: (context, _) {
        debugPrint(
          '[startup] MaterialApp build: '
          'notifier=${identityHashCode(_appStateNotifier)}, '
          'loading = ${_appStateNotifier.loading}',
        );
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'Nanda Luxury Yachts',
          localizationsDelegates: [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', '')],
          theme: ThemeData(brightness: Brightness.light, useMaterial3: true),
          themeMode: _themeMode,
          routerConfig: _router,
        );
      },
    );
  }
}

class NavBarPage extends StatefulWidget {
  NavBarPage({
    Key? key,
    this.initialPage,
    this.page,
    this.disableResizeToAvoidBottomInset = false,
  }) : super(key: key);

  final String? initialPage;
  final Widget? page;
  final bool disableResizeToAvoidBottomInset;

  @override
  _NavBarPageState createState() => _NavBarPageState();
}

/// This is the private State class that goes with NavBarPage.
class _NavBarPageState extends State<NavBarPage> {
  String _currentPageName = 'Explore';

  @override
  void initState() {
    super.initState();
    _currentPageName = widget.initialPage ?? _currentPageName;
  }

  @override
  void didUpdateWidget(NavBarPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialPage != null &&
        widget.initialPage != oldWidget.initialPage) {
      _currentPageName = widget.initialPage!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final tabs = <String, Widget>{
      'Explore': ExploreWidget(),
      'TripsLoged': TripsLogedWidget(),
      'Profile': ProfileWidget(),
    };
    final tabKeys = tabs.keys.toList();
    final currentIndex = tabKeys.indexOf(_currentPageName);

    return Scaffold(
      resizeToAvoidBottomInset: !widget.disableResizeToAvoidBottomInset,
      body: IndexedStack(
        index: currentIndex < 0 ? 0 : currentIndex,
        children: tabs.values.toList(),
      ),
      bottomNavigationBar: Visibility(
        visible: responsiveVisibility(
          context: context,
          tabletLandscape: false,
          desktop: false,
        ),
        child: NavigationBar(
          onDestinationSelected: (i) => safeSetState(() {
            _currentPageName = tabKeys[i];
            FFAppState().navIndex = i;
          }),
          selectedIndex: currentIndex < 0 ? 0 : currentIndex,
          destinations: const <NavigationDestination>[
            NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore), label: 'Explore'),
            NavigationDestination(icon: Icon(Icons.directions_boat_outlined), selectedIcon: Icon(Icons.directions_boat), label: 'Trips'),
            NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
