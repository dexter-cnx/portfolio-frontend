import 'dart:async';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';



import 'app_routes.dart';
import 'injection_container.dart';
import 'src/core/network/api_client.dart';
import 'src/features/auth/presentation/pages/auth_page.dart';
import 'src/features/auth/presentation/pages/reset_password_page.dart';
import 'src/features/portfolio/presentation/pages/dashboard_page.dart';
import 'src/features/portfolio/presentation/pages/home_page.dart';
import 'src/features/portfolio/presentation/pages/public_portfolio_detail_page.dart';


void main() {
  runZonedGuarded(() async {
    await dotenv.load(fileName: ".env");
    WidgetsFlutterBinding.ensureInitialized();
    await initInjection();
    runApp(const MyApp());
  },(e, stack) {
    debugPrint(e.toString());
    debugPrint(stack.toString());
  },);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio Clean Architecture',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      initialRoute: AppRoutes.home,
      routes: {
        AppRoutes.home: (_) => const HomePage(),
        AppRoutes.auth: (_) => const AuthPage(),
        AppRoutes.dashboard: (_) => const DashboardPage(),
        AppRoutes.publicDetail: (_) => const PublicPortfolioDetailPage(),
        AppRoutes.resetPassword: (_) =>
            ResetPasswordPage(client: sl<ApiClient>()),
      },
    );
  }
}
