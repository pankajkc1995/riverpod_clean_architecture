import 'package:flutter_starter/src/imports/core_imports.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    Widget current = _buildCupertinoApp(context);
    current = ScreenUtilWrapper(child: current);
    return current;
  }

  Widget _buildCupertinoApp(BuildContext context) {
    return CupertinoApp.router(
      title: 'Flutter Starter',
      debugShowCheckedModeBanner: false,
      showPerformanceOverlay: true,
      theme: buildCupertinoTheme(primaryColorHex: '#409096'),
      routerConfig: appRouter,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      builder: (context, child) {
        Widget current = child!;
        current = SkeletonWrapper(child: current);
        current = SessionListenerWrapper(child: current);
        
        // Ensure Material themes (tokens, widget styles like dialogs/buttons/inputs) 
        // are available even in Cupertino mode, as many apps use a mix of both.
        current = Theme(
          data: (MediaQuery.of(context).platformBrightness == Brightness.dark)
              ? buildDarkTheme(primaryColorHex: '#409096')
              : buildLightTheme(primaryColorHex: '#409096'),
          child: current,
        );
        return current;
      },
    );
  }
}