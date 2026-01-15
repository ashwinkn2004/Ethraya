import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'router.dart';
import 'auth_state.dart';

void main() async {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await Hive.initFlutter();
  
  // Open the auth box (creating it if it doesn't exist)
  await Hive.openBox(kAuthBox);

  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Ethraya',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF8F6F6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFEC4913),
          primary: const Color(0xFFEC4913),
          surface: Colors.white,
          onSurface: const Color(0xFF111827), // text-gray-900
        ),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(
          Theme.of(context).textTheme,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F6F6), // background-light
          surfaceTintColor: Colors.transparent,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF221510),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFEC4913),
          brightness: Brightness.dark,
          primary: const Color(0xFFEC4913),
          surface: const Color(0xFF2E1E1A),
          onSurface: Colors.white,
        ),
        textTheme: GoogleFonts.plusJakartaSansTextTheme(
          Theme.of(context).textTheme.apply(bodyColor: Colors.white, displayColor: Colors.white),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF221510), // background-dark
          surfaceTintColor: Colors.transparent,
        ),
      ),
      themeMode: ThemeMode.system, // Or adjust based on user preference
      routerConfig: router,
      debugShowCheckedModeBanner: false,
    );
  }
}
