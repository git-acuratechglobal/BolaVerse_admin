import 'package:firebase_core/firebase_core.dart';
import 'package:bola_verse/live/live_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bola_verse/core/router/app_router.dart';
import 'package:bola_verse/core/theme/app_theme.dart';
import 'package:bola_verse/features/admin/providers/admin_auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(options: firebaseOptions).timeout(const Duration(seconds: 20));
  } catch (e) {
    runApp(MaterialApp(home: Scaffold(body: Center(child: SelectableText('Firebase did not start: $e')))));
    return;
  }
  runApp(
    const ProviderScope(
      child: BolaVersaAdminApp(),
    ),
  );
}

class BolaVersaAdminApp extends ConsumerWidget {
  const BolaVersaAdminApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final isRestoring = ref.watch(adminAuthProvider.select((s) => s.isRestoring));

    return MaterialApp.router(
      title: 'BolaVersa Admin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      routerConfig: router,
      builder: (context, child) {
        if (isRestoring) {
          return const Scaffold(
            backgroundColor: AppColors.backgroundDark,
            body: Center(
              child: CircularProgressIndicator(color: AppColors.accent),
            ),
          );
        }
        return child ?? const SizedBox.shrink();
      },
    );
  }
}
