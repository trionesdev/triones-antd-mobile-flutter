library;

import 'package:flutter/widgets.dart';
import '../../../trionesdev_antd_mobile.dart';
import '../base/surface.dart';

enum AntThemeMode { system, light, dark }

///@component App 应用
class AntApp extends StatelessWidget {
  const AntApp({
    super.key,
    this.navigatorKey,
    this.home,
    Map<String, WidgetBuilder> this.routes = const <String, WidgetBuilder>{},
    this.initialRoute,
    this.onGenerateRoute,
    this.onGenerateInitialRoutes,
    this.onUnknownRoute,
    this.onNavigationNotification,
    List<NavigatorObserver> this.navigatorObservers =
        const <NavigatorObserver>[],
    this.builder,
    this.title = '',
    this.onGenerateTitle,
    this.color,
    this.theme,
    this.darkTheme,
    this.highContrastTheme,
    this.highContrastDarkTheme,
    this.themeMode = AntThemeMode.system,
    this.locale,
    this.localizationsDelegates,
    this.localeListResolutionCallback,
    this.localeResolutionCallback,
    this.supportedLocales = const <Locale>[Locale('en', 'US')],
    this.showPerformanceOverlay = false,
    this.showSemanticsDebugger = false,
    this.debugShowCheckedModeBanner = true,
    this.shortcuts,
    this.actions,
    this.restorationScopeId,
    this.scrollBehavior,
  }) : routeInformationProvider = null,
       routeInformationParser = null,
       routerDelegate = null,
       backButtonDispatcher = null,
       routerConfig = null,
       _usesRouter = false;

  const AntApp.router({
    super.key,
    this.routeInformationProvider,
    this.routeInformationParser,
    this.routerDelegate,
    this.routerConfig,
    this.backButtonDispatcher,
    this.builder,
    this.title,
    this.onGenerateTitle,
    this.onNavigationNotification,
    this.color,
    this.theme,
    this.darkTheme,
    this.highContrastTheme,
    this.highContrastDarkTheme,
    this.themeMode = AntThemeMode.system,
    this.locale,
    this.localizationsDelegates,
    this.localeListResolutionCallback,
    this.localeResolutionCallback,
    this.supportedLocales = const <Locale>[Locale('en', 'US')],
    this.showPerformanceOverlay = false,
    this.showSemanticsDebugger = false,
    this.debugShowCheckedModeBanner = true,
    this.shortcuts,
    this.actions,
    this.restorationScopeId,
    this.scrollBehavior,
  }) : assert(routerDelegate != null || routerConfig != null),
       navigatorObservers = null,
       navigatorKey = null,
       onGenerateRoute = null,
       home = null,
       onGenerateInitialRoutes = null,
       onUnknownRoute = null,
       routes = null,
       initialRoute = null,
       _usesRouter = true;

  final bool _usesRouter;

  final GlobalKey<NavigatorState>? navigatorKey;
  final Widget? home;
  final Map<String, WidgetBuilder>? routes;
  final String? initialRoute;
  final RouteFactory? onGenerateRoute;
  final InitialRouteListFactory? onGenerateInitialRoutes;
  final RouteFactory? onUnknownRoute;
  final NotificationListenerCallback<NavigationNotification>?
  onNavigationNotification;
  final List<NavigatorObserver>? navigatorObservers;
  final RouteInformationProvider? routeInformationProvider;
  final RouteInformationParser<Object>? routeInformationParser;
  final RouterDelegate<Object>? routerDelegate;
  final BackButtonDispatcher? backButtonDispatcher;
  final RouterConfig<Object>? routerConfig;
  final TransitionBuilder? builder;
  final String? title;
  final GenerateAppTitle? onGenerateTitle;
  final AntThemeData? theme;
  final AntThemeData? darkTheme;
  final AntThemeData? highContrastTheme;
  final AntThemeData? highContrastDarkTheme;
  final AntThemeMode? themeMode;
  final Color? color;
  final Locale? locale;
  final Iterable<LocalizationsDelegate<dynamic>>? localizationsDelegates;
  final LocaleListResolutionCallback? localeListResolutionCallback;
  final LocaleResolutionCallback? localeResolutionCallback;
  final Iterable<Locale> supportedLocales;
  final bool showPerformanceOverlay;
  final bool showSemanticsDebugger;
  final bool debugShowCheckedModeBanner;
  final Map<ShortcutActivator, Intent>? shortcuts;
  final Map<Type, Action<Intent>>? actions;
  final String? restorationScopeId;
  final ScrollBehavior? scrollBehavior;

  AntThemeData _resolveAntTheme(BuildContext context) {
    final bool dark = switch (themeMode ?? AntThemeMode.system) {
      AntThemeMode.light => false,
      AntThemeMode.dark => true,
      AntThemeMode.system =>
        MediaQuery.platformBrightnessOf(context) == Brightness.dark,
    };
    final bool highContrast = MediaQuery.highContrastOf(context);
    final AntThemeData? resolved =
        dark
            ? (highContrast ? highContrastDarkTheme : null) ??
                darkTheme ??
                theme
            : (highContrast ? highContrastTheme : null) ?? theme;
    return resolved ?? AntThemeData.fallback();
  }

  Widget _buildAppChild(BuildContext context, Widget? child) {
    final AntThemeData antTheme = _resolveAntTheme(context);
    return _HeroScope(
      theme: antTheme,
      child: DefaultSelectionStyle(
        cursorColor: antTheme.colorPrimary,
        selectionColor: antTheme.colorPrimary.withValues(alpha: 0.3),
        child: AntSurface(
          // Builder 保证 builder 回调能拿到 AntTheme
          child: Builder(
            builder:
                (context) =>
                    builder?.call(context, child) ??
                    child ??
                    const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }

  Color get _color => color ?? (theme ?? AntThemeData.fallback()).colorPrimary;

  @override
  Widget build(BuildContext context) {
    if (_usesRouter) {
      return WidgetsApp.router(
        routeInformationProvider: routeInformationProvider,
        routeInformationParser: routeInformationParser,
        routerDelegate: routerDelegate,
        routerConfig: routerConfig,
        backButtonDispatcher: backButtonDispatcher,
        builder: _buildAppChild,
        title: title ?? '',
        onGenerateTitle: onGenerateTitle,
        onNavigationNotification: onNavigationNotification,
        color: _color,
        locale: locale,
        localizationsDelegates: localizationsDelegates,
        localeListResolutionCallback: localeListResolutionCallback,
        localeResolutionCallback: localeResolutionCallback,
        supportedLocales: supportedLocales,
        showPerformanceOverlay: showPerformanceOverlay,
        showSemanticsDebugger: showSemanticsDebugger,
        debugShowCheckedModeBanner: debugShowCheckedModeBanner,
        shortcuts: shortcuts,
        actions: actions,
        restorationScopeId: restorationScopeId,
      ).withScrollBehavior(scrollBehavior);
    }

    return WidgetsApp(
      navigatorKey: navigatorKey,
      home: home,
      routes: routes ?? const <String, WidgetBuilder>{},
      pageRouteBuilder:
          <T>(RouteSettings settings, WidgetBuilder builder) =>
              AntPageRoute<T>(settings: settings, builder: builder),
      initialRoute: initialRoute,
      onGenerateRoute: onGenerateRoute,
      onGenerateInitialRoutes: onGenerateInitialRoutes,
      onUnknownRoute: onUnknownRoute,
      onNavigationNotification: onNavigationNotification,
      navigatorObservers: navigatorObservers ?? const <NavigatorObserver>[],
      builder: _buildAppChild,
      title: title ?? '',
      onGenerateTitle: onGenerateTitle,
      color: _color,
      locale: locale,
      localizationsDelegates: localizationsDelegates,
      localeListResolutionCallback: localeListResolutionCallback,
      localeResolutionCallback: localeResolutionCallback,
      supportedLocales: supportedLocales,
      showPerformanceOverlay: showPerformanceOverlay,
      showSemanticsDebugger: showSemanticsDebugger,
      debugShowCheckedModeBanner: debugShowCheckedModeBanner,
      shortcuts: shortcuts,
      actions: actions,
      restorationScopeId: restorationScopeId,
    ).withScrollBehavior(scrollBehavior);
  }
}

extension on Widget {
  Widget withScrollBehavior(ScrollBehavior? behavior) =>
      behavior == null
          ? this
          : ScrollConfiguration(behavior: behavior, child: this);
}

/// 提供 [AntTheme]，并为 Navigator 开启 Hero 动画。
class _HeroScope extends StatefulWidget {
  const _HeroScope({required this.theme, required this.child});

  final AntThemeData theme;
  final Widget child;

  @override
  State<_HeroScope> createState() => _HeroScopeState();
}

class _HeroScopeState extends State<_HeroScope> {
  final HeroController _controller = HeroController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return HeroControllerScope(
      controller: _controller,
      child: AntTheme(data: widget.theme, child: widget.child),
    );
  }
}
