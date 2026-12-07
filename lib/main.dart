import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'package:kasir_pintar/core/router.dart' as app_routes;
import 'package:kasir_pintar/data/repositories/auth_repository.dart';
import 'package:kasir_pintar/data/repositories/dummy_auth_repository.dart';
import 'package:kasir_pintar/providers/auth_provider.dart';
import 'package:kasir_pintar/screens/login_screen.dart';
import 'package:kasir_pintar/tokens/design_tokens.dart';

/// Global navigator key agar bisa mendorong layar dari mana saja.
final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

/// ============== PEMILIH IMPLEMENTASI AUTH ==================
///
/// Satu baris ini menentukan implementasi auth yang dipakai.
final AuthRepository authRepo = DummyAuthRepository();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AuthProvider(authRepo),
      child: _buildApp(),
    );
  }

  Widget _buildApp() {
    return MaterialApp(
      title: 'Kasir Pro UMKM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.light(
          primary: DesignTokens.primary,
          primaryContainer: DesignTokens.primaryContainer,
          secondary: DesignTokens.primary,
          secondaryContainer: DesignTokens.primaryLight,
          surface: DesignTokens.surface,
          surfaceContainer: DesignTokens.surfaceVariant,
          error: DesignTokens.error,
          onPrimary: DesignTokens.textWhite,
          onPrimaryContainer: DesignTokens.textPrimary,
          onSecondary: DesignTokens.textWhite,
          onSurface: DesignTokens.textPrimary,
          onError: DesignTokens.textWhite,
        ),
        scaffoldBackgroundColor: DesignTokens.background,
        fontFamily: DesignTokens.fontFamily,
      ),
      navigatorKey: _navigatorKey,
      initialRoute: app_routes.Router.login,
      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: const RouteSettings(name: app_routes.Router.login),
        );
      },
      routes: app_routes.Router.routes,
    );
  }
}

void main() {
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}
