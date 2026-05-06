import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_theme.dart';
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

  bool get loading => user == null || showSplashImage;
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
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => appStateNotifier.loggedIn
          ? SplashScreenWidget()
          : SplashScreenWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? SplashScreenWidget()
              : SplashScreenWidget(),
        ),
        FFRoute(
          name: OnboardingRoleScreenWidget.routeName,
          path: OnboardingRoleScreenWidget.routePath,
          builder: (context, params) => OnboardingRoleScreenWidget(),
        ),
        FFRoute(
          name: AuthenticationScreenWidget.routeName,
          path: AuthenticationScreenWidget.routePath,
          builder: (context, params) => AuthenticationScreenWidget(),
        ),
        FFRoute(
          name: KycDocumentUploadScreenWidget.routeName,
          path: KycDocumentUploadScreenWidget.routePath,
          builder: (context, params) => KycDocumentUploadScreenWidget(),
        ),
        FFRoute(
          name: GenerateWardInviteScreenWidget.routeName,
          path: GenerateWardInviteScreenWidget.routePath,
          builder: (context, params) => GenerateWardInviteScreenWidget(),
        ),
        FFRoute(
          name: GuardianDashboardScreenWidget.routeName,
          path: GuardianDashboardScreenWidget.routePath,
          builder: (context, params) => GuardianDashboardScreenWidget(),
        ),
        FFRoute(
          name: AddFundsScreenWidget.routeName,
          path: AddFundsScreenWidget.routePath,
          builder: (context, params) => AddFundsScreenWidget(
            userId: params.getParam(
              'userId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: TransactionHistoryScreenWidget.routeName,
          path: TransactionHistoryScreenWidget.routePath,
          builder: (context, params) => TransactionHistoryScreenWidget(
            userId: params.getParam(
              'userId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ReviewRequestScreenWidget.routeName,
          path: ReviewRequestScreenWidget.routePath,
          builder: (context, params) => ReviewRequestScreenWidget(
            requestId: params.getParam(
              'requestId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: SpendControlsScreenWidget.routeName,
          path: SpendControlsScreenWidget.routePath,
          builder: (context, params) => SpendControlsScreenWidget(
            wardId: params.getParam(
              'wardId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: AiAssistantChatScreenWidget.routeName,
          path: AiAssistantChatScreenWidget.routePath,
          builder: (context, params) => AiAssistantChatScreenWidget(),
        ),
        FFRoute(
          name: KycLivenessCheckScreenWidget.routeName,
          path: KycLivenessCheckScreenWidget.routePath,
          builder: (context, params) => KycLivenessCheckScreenWidget(),
        ),
        FFRoute(
          name: UserProfileSettingsScreenWidget.routeName,
          path: UserProfileSettingsScreenWidget.routePath,
          builder: (context, params) => UserProfileSettingsScreenWidget(),
        ),
        FFRoute(
          name: NotificationHubScreenWidget.routeName,
          path: NotificationHubScreenWidget.routePath,
          builder: (context, params) => NotificationHubScreenWidget(),
        ),
        FFRoute(
          name: KycIdentityDetailsScreenWidget.routeName,
          path: KycIdentityDetailsScreenWidget.routePath,
          builder: (context, params) => KycIdentityDetailsScreenWidget(),
        ),
        FFRoute(
          name: KycSubmissionSuccessScreenWidget.routeName,
          path: KycSubmissionSuccessScreenWidget.routePath,
          builder: (context, params) => KycSubmissionSuccessScreenWidget(),
        ),
        FFRoute(
          name: WardLinkingSuccessScreenWidget.routeName,
          path: WardLinkingSuccessScreenWidget.routePath,
          builder: (context, params) => WardLinkingSuccessScreenWidget(
            guardianId: params.getParam(
              'guardianId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: VerifyLinkingOtpScreenWidget.routeName,
          path: VerifyLinkingOtpScreenWidget.routePath,
          builder: (context, params) => VerifyLinkingOtpScreenWidget(),
        ),
        FFRoute(
          name: GuardianLinkingSuccessScreenWidget.routeName,
          path: GuardianLinkingSuccessScreenWidget.routePath,
          builder: (context, params) => GuardianLinkingSuccessScreenWidget(
            wardId: params.getParam(
              'wardId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: SplashScreenWidget.routeName,
          path: SplashScreenWidget.routePath,
          builder: (context, params) => SplashScreenWidget(),
        ),
        FFRoute(
          name: SignInScreenWidget.routeName,
          path: SignInScreenWidget.routePath,
          builder: (context, params) => SignInScreenWidget(),
        ),
        FFRoute(
          name: RequestMoneyScreenWidget.routeName,
          path: RequestMoneyScreenWidget.routePath,
          builder: (context, params) => RequestMoneyScreenWidget(),
        ),
        FFRoute(
          name: AddFundsSuccessScreenWidget.routeName,
          path: AddFundsSuccessScreenWidget.routePath,
          builder: (context, params) => AddFundsSuccessScreenWidget(
            amount: params.getParam(
              'amount',
              ParamType.String,
            ),
            method: params.getParam(
              'method',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: RequestSuccessScreenWidget.routeName,
          path: RequestSuccessScreenWidget.routePath,
          builder: (context, params) => RequestSuccessScreenWidget(
            amount: params.getParam(
              'amount',
              ParamType.String,
            ),
            guardianName: params.getParam(
              'guardianName',
              ParamType.String,
            ),
            category: params.getParam(
              'category',
              ParamType.String,
            ),
            reason: params.getParam(
              'reason',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: WardDetailScreenWidget.routeName,
          path: WardDetailScreenWidget.routePath,
          builder: (context, params) => WardDetailScreenWidget(
            wardId: params.getParam(
              'wardId',
              ParamType.String,
            ),
            wardName: params.getParam(
              'wardName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: TransactionDetailScreenWidget.routeName,
          path: TransactionDetailScreenWidget.routePath,
          builder: (context, params) => TransactionDetailScreenWidget(
            transactionId: params.getParam(
              'transactionId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: GuardianApprovalSuccessScreenWidget.routeName,
          path: GuardianApprovalSuccessScreenWidget.routePath,
          builder: (context, params) => GuardianApprovalSuccessScreenWidget(),
        ),
        FFRoute(
          name: WardDashboardScreenNewWidget.routeName,
          path: WardDashboardScreenNewWidget.routePath,
          builder: (context, params) => WardDashboardScreenNewWidget(),
        ),
        FFRoute(
          name: MerchantWhitelistScreenWidget.routeName,
          path: MerchantWhitelistScreenWidget.routePath,
          builder: (context, params) => MerchantWhitelistScreenWidget(
            wardId: params.getParam(
              'wardId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: MonthlyReportScreenWidget.routeName,
          path: MonthlyReportScreenWidget.routePath,
          builder: (context, params) => MonthlyReportScreenWidget(),
        ),
        FFRoute(
          name: VerifyOtpScreenWidget.routeName,
          path: VerifyOtpScreenWidget.routePath,
          builder: (context, params) => VerifyOtpScreenWidget(),
        ),
        FFRoute(
          name: KycSubmissionApprovedScreenWidget.routeName,
          path: KycSubmissionApprovedScreenWidget.routePath,
          builder: (context, params) => KycSubmissionApprovedScreenWidget(),
        ),
        FFRoute(
          name: KycSubmissionRejectedScreenWidget.routeName,
          path: KycSubmissionRejectedScreenWidget.routePath,
          builder: (context, params) => KycSubmissionRejectedScreenWidget(),
        ),
        FFRoute(
          name: SendMoneyScreenWidget.routeName,
          path: SendMoneyScreenWidget.routePath,
          builder: (context, params) => SendMoneyScreenWidget(),
        ),
        FFRoute(
          name: AddRecipientSendScreenWidget.routeName,
          path: AddRecipientSendScreenWidget.routePath,
          builder: (context, params) => AddRecipientSendScreenWidget(
            enteredAmount: params.getParam(
              'enteredAmount',
              ParamType.int,
            ),
          ),
        ),
        FFRoute(
          name: ReviewSendScreenWidget.routeName,
          path: ReviewSendScreenWidget.routePath,
          builder: (context, params) => ReviewSendScreenWidget(
            amount: params.getParam(
              'amount',
              ParamType.int,
            ),
            recipientAccount: params.getParam(
              'recipientAccount',
              ParamType.String,
            ),
            bankName: params.getParam(
              'bankName',
              ParamType.String,
            ),
            recipientName: params.getParam(
              'recipientName',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: SendSuccessScreenWidget.routeName,
          path: SendSuccessScreenWidget.routePath,
          builder: (context, params) => SendSuccessScreenWidget(
            amountDisplay: params.getParam(
              'amountDisplay',
              ParamType.String,
            ),
            recipientName: params.getParam(
              'recipientName',
              ParamType.String,
            ),
            transactionRef: params.getParam(
              'transactionRef',
              ParamType.String,
            ),
            transactionId: params.getParam(
              'transactionId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: SendFailedScreenWidget.routeName,
          path: SendFailedScreenWidget.routePath,
          builder: (context, params) => SendFailedScreenWidget(
            amountDisplay: params.getParam(
              'amountDisplay',
              ParamType.String,
            ),
            recipientName: params.getParam(
              'recipientName',
              ParamType.String,
            ),
            failureReason: params.getParam(
              'failureReason',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: ChatAiScreenWidget.routeName,
          path: ChatAiScreenWidget.routePath,
          builder: (context, params) => ChatAiScreenWidget(),
        )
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
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/splashScreen';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  name: state.name,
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
              : MaterialPage(
                  key: state.pageKey, name: state.name, child: child);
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

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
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
