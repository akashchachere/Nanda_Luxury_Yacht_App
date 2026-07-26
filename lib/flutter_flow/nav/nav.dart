import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/auth/base_auth_user_provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  // Authentication refreshes the router independently. It must not keep the
  // visual splash active while Firebase resolves a signed-out/offline state.
  bool get loading => showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    debugPrint('[startup] AppState auth updated: initial=${initialUser != null}, loggedIn=${newUser.loggedIn}');
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    debugPrint('[startup] splash gate cleared; loading=$loading');
    notifyListeners();
  }

  @override
  void notifyListeners() {
    debugPrint(
      '[startup] AppStateNotifier.notifyListeners: '
      'notifier=${identityHashCode(this)}, loading = $loading',
    );
    super.notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) =>
          appStateNotifier.loggedIn ? LoaderWidget() : InitailloginWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) =>
              appStateNotifier.loggedIn ? LoaderWidget() : InitailloginWidget(),
        ),
        FFRoute(
            name: ExploreWidget.routeName,
            path: ExploreWidget.routePath,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(initialPage: 'Explore')
                : NavBarPage(
                    initialPage: 'Explore',
                    page: ExploreWidget(),
                  )),
        FFRoute(
          name: ProfileWidget.routeName,
          path: ProfileWidget.routePath,
          builder: (context, params) => NavBarPage(initialPage: 'Profile'),
        ),
        FFRoute(
            name: TripsLogedWidget.routeName,
            path: TripsLogedWidget.routePath,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(initialPage: 'TripsLoged')
                : NavBarPage(
                    initialPage: 'TripsLoged',
                    page: TripsLogedWidget(),
                  )),
        FFRoute(
          name: ReviewFiveWidget.routeName,
          path: ReviewFiveWidget.routePath,
          builder: (context, params) => ReviewFiveWidget(),
        ),
        FFRoute(
          name: LoginSignupWidget.routeName,
          path: LoginSignupWidget.routePath,
          builder: (context, params) => LoginSignupWidget(),
        ),
        FFRoute(
          name: Auth1Widget.routeName,
          path: Auth1Widget.routePath,
          builder: (context, params) => Auth1Widget(),
        ),
        FFRoute(
          name: Auth4OnboardingOneWidget.routeName,
          path: Auth4OnboardingOneWidget.routePath,
          builder: (context, params) => Auth4OnboardingOneWidget(
            index: params.getParam(
              'index',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: Auth4WelcomeWidget.routeName,
          path: Auth4WelcomeWidget.routePath,
          builder: (context, params) => Auth4WelcomeWidget(),
        ),
        FFRoute(
          name: Auth4OnboardingPhoneVerifyWidget.routeName,
          path: Auth4OnboardingPhoneVerifyWidget.routePath,
          builder: (context, params) => Auth4OnboardingPhoneVerifyWidget(
            phoneNumber: params.getParam(
              'phoneNumber',
              ParamType.String,
            ),
            isLogin: params.getParam(
              'isLogin',
              ParamType.bool,
            ),
          ),
        ),
        FFRoute(
          name: Auth4LoginWidget.routeName,
          path: Auth4LoginWidget.routePath,
          builder: (context, params) => Auth4LoginWidget(),
        ),
        FFRoute(
          name: Auth4HomeWidget.routeName,
          path: Auth4HomeWidget.routePath,
          builder: (context, params) => Auth4HomeWidget(),
        ),
        FFRoute(
          name: ProductWidget.routeName,
          path: ProductWidget.routePath,
          builder: (context, params) => ProductWidget(),
        ),
        FFRoute(
          name: TripsWidget.routeName,
          path: TripsWidget.routePath,
          builder: (context, params) => TripsWidget(),
        ),
        FFRoute(
            name: ReviewWidget.routeName,
            path: ReviewWidget.routePath,
            builder: (context, params) => params.isEmpty
                ? NavBarPage(initialPage: 'review')
                : NavBarPage(
                    initialPage: 'review',
                    page: ReviewWidget(),
                  )),
        FFRoute(
          name: YachtaddvendorWidget.routeName,
          path: YachtaddvendorWidget.routePath,
          builder: (context, params) => YachtaddvendorWidget(),
        ),
        FFRoute(
          name: YachtbookingWidget.routeName,
          path: YachtbookingWidget.routePath,
          builder: (context, params) => YachtbookingWidget(
            image: params.getParam('image', ParamType.String),
            description: params.getParam('description', ParamType.String),
            price: params.getParam('price', ParamType.int),
            yref: params.getParam(
              'yref',
              ParamType.DocumentReference,
              collectionNamePath: ['yachts'],
            ),
          ),
        ),
        FFRoute(
          name: UserrWidget.routeName,
          path: UserrWidget.routePath,
          builder: (context, params) => UserrWidget(),
        ),
        FFRoute(
          name: UserSignupWidget.routeName,
          path: UserSignupWidget.routePath,
          builder: (context, params) => UserSignupWidget(
            firstName: params.getParam(
              'firstName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: VendorSignupScreenWidget.routeName,
          path: VendorSignupScreenWidget.routePath,
          builder: (context, params) => VendorSignupScreenWidget(),
        ),
        FFRoute(
          name: VendorrWidget.routeName,
          path: VendorrWidget.routePath,
          builder: (context, params) => VendorrWidget(),
        ),
        FFRoute(
          name: InitailloginWidget.routeName,
          path: InitailloginWidget.routePath,
          builder: (context, params) => InitailloginWidget(),
        ),
        FFRoute(
          name: TestWidget.routeName,
          path: TestWidget.routePath,
          builder: (context, params) => TestWidget(),
        ),
        FFRoute(
          name: VendordashboardWidget.routeName,
          path: VendordashboardWidget.routePath,
          builder: (context, params) => VendordashboardWidget(),
        ),
        FFRoute(
          name: VendEarningWidget.routeName,
          path: VendEarningWidget.routePath,
          builder: (context, params) => VendEarningWidget(),
        ),
        FFRoute(
          name: UserprofileWidget.routeName,
          path: UserprofileWidget.routePath,
          builder: (context, params) => params.isEmpty
              ? NavBarPage(initialPage: 'userprofile')
              : UserprofileWidget(),
        ),
        FFRoute(
          name: LoaderWidget.routeName,
          path: LoaderWidget.routePath,
          builder: (context, params) => LoaderWidget(),
        ),
        FFRoute(
          name: TermsandcondWidget.routeName,
          path: TermsandcondWidget.routePath,
          builder: (context, params) => TermsandcondWidget(),
        ),
        FFRoute(
          name: TermsandprivacyWidget.routeName,
          path: TermsandprivacyWidget.routePath,
          builder: (context, params) => TermsandprivacyWidget(),
        ),
        FFRoute(
          name: VendorsettlementWidget.routeName,
          path: VendorsettlementWidget.routePath,
          builder: (context, params) => VendorsettlementWidget(),
        ),
        FFRoute(
          name: YachteditWidget.routeName,
          path: YachteditWidget.routePath,
          builder: (context, params) => YachteditWidget(
            yachtrefs: params.getParam(
              'yachtrefs',
              ParamType.DocumentReference,
              collectionNamePath: ['yachts'],
            ),
          ),
        ),
        FFRoute(
          name: InstructWidget.routeName,
          path: InstructWidget.routePath,
          builder: (context, params) => InstructWidget(),
        ),
        FFRoute(
          name: UserSignupCopyWidget.routeName,
          path: UserSignupCopyWidget.routePath,
          builder: (context, params) => UserSignupCopyWidget(
            firstName: params.getParam('firstName', ParamType.String),
          ),
        ),
        FFRoute(
          name: AgreementWidget.routeName,
          path: AgreementWidget.routePath,
          builder: (context, params) => AgreementWidget(),
        ),
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            debugPrint(
              '[startup] GoRouter redirect: ${state.uri} -> '
              '$redirectLocation (saved protected route)',
            );
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            debugPrint(
              '[startup] GoRouter redirect: ${state.uri} -> /initaillogin '
              '(authentication required)',
            );
            return '/initaillogin';
          }
          debugPrint(
            '[startup] GoRouter decision: stay on ${state.uri}; '
            'loggedIn=${appStateNotifier.loggedIn}; loading=${appStateNotifier.loading}',
          );
          return null;
        },
        pageBuilder: (context, state) {
          debugPrint(
            '[startup] pageBuilder: route=${state.uri}, '
            'notifier=${identityHashCode(appStateNotifier)}, '
            'loading = ${appStateNotifier.loading}',
          );
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          // GoRouter can retain the same route match while its refresh
          // listenable changes. Keep the splash gate itself listenable so its
          // removal never depends on GoRouter rebuilding this page builder.
          final child = AnimatedBuilder(
            animation: appStateNotifier,
            builder: (context, _) {
              debugPrint(
                '[startup] splash child selection: route=${state.uri}, '
                'loading = ${appStateNotifier.loading}, '
                'rendering=${appStateNotifier.loading ? 'splash' : 'page'}',
              );
              if (!appStateNotifier.loading) {
                return page;
              }
              return Container(
                color: Colors.transparent,
                child: Center(
                  child: Image.asset(
                    'assets/images/nanda-removebg.png',
                    width: 400.0,
                    height: 200.0,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
          );

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(
        hasTransition: true,
        transitionType: PageTransitionType.fade,
        duration: Duration(milliseconds: 250),
      );
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
