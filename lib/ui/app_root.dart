import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants.dart';
import '../state/controllers.dart';
import 'intro/intro_screen.dart';
import 'screens/admin_screens.dart';
import 'screens/auth_screens.dart';
import 'screens/user_screens.dart';
import 'theme/campus_theme.dart';

/// Root application widget integrating the Campus Navigator Stitch UI Kit:
/// - Amethyst (#9055A2) & Space Indigo (#2E294E) Material 3 Light & Dark themes
/// - Roman Urdu (`EN` / `UR`) & Dark Mode live toggles (`UiPreferencesController`)
/// - Intro Splash (`01_intro_splash`) -> Auth Gate (`02_welcome`..`05_reset_password`)
///   -> Role-based User (`06_user_home`..`16_profile_user`) or Admin (`17_admin_dashboard`..`28_admin_profile`) shells.
class AppRoot extends StatefulWidget {
  const AppRoot({super.key});

  @override
  State<AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<AppRoot> {
  bool _introDone = false;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<UiPreferencesController>(
      create: (_) => UiPreferencesController(),
      child: Consumer<UiPreferencesController>(
        builder: (context, prefs, _) {
          return MaterialApp(
            title: AppTerms.appName,
            debugShowCheckedModeBanner: false,
            theme: CampusTheme.light(),
            darkTheme: CampusTheme.dark(),
            themeMode: prefs.isDark ? ThemeMode.dark : ThemeMode.light,
            home: !_introDone
                ? IntroScreen(
                    onFinished: () {
                      if (mounted) {
                        setState(() => _introDone = true);
                      }
                    },
                  )
                : const _RoleRouterShell(),
          );
        },
      ),
    );
  }
}

class _RoleRouterShell extends StatelessWidget {
  const _RoleRouterShell();

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();

    switch (auth.status) {
      case AuthStatus.unknown:
        return Scaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: CampusColors.primaryCtaGradient,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SizedBox(
                    width: 72,
                    height: 82,
                    child: CustomPaint(painter: CampusLogoPainter()),
                  ),
                  const SizedBox(height: 18),
                  const CircularProgressIndicator(color: Colors.white),
                ],
              ),
            ),
          ),
        );
      case AuthStatus.signedOut:
        return const AuthGateScreen();
      case AuthStatus.signedIn:
        return auth.isAdmin
            ? const AdminShellScreen()
            : const UserShellScreen();
    }
  }
}
