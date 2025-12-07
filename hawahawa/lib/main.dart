import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hawahawa/constants/colors.dart';
import 'package:hawahawa/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  ServicesBinding.instance.keyboard.addHandler(_globalKeyHandler);

  runApp(const ProviderScope(child: PixelWeatherApp()));
}

bool _globalKeyHandler(KeyEvent event) {
  if (event is KeyDownEvent) {
    final isCtrlPressed =
        HardwareKeyboard.instance.isControlPressed ||
        HardwareKeyboard.instance.isMetaPressed;
    final isDeleteKey =
        event.logicalKey == LogicalKeyboardKey.delete ||
        event.logicalKey == LogicalKeyboardKey.backspace;

    if (isCtrlPressed && isDeleteKey) {
      _performGlobalDebugReset();
      return true;
    }
  }
  return false;
}

Future<void> _performGlobalDebugReset() async {
  try {
    final navigator = navigatorKey.currentState;
    if (navigator != null) {
      navigator.pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (context) => const SplashScreen(reset: true),
        ),
        (route) => false,
      );
    }
  } catch (e) {
    debugPrint('Error during global reset: $e');
  }
}

class PixelWeatherApp extends ConsumerWidget {
  const PixelWeatherApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'HawaHawa',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: _appTheme,
      navigatorKey: navigatorKey,
      home: const SplashScreen(reset: false),
    );
  }
}

final ThemeData _appTheme = ThemeData(
  brightness: Brightness.dark,
  fontFamily: 'BoldPixels',
  primaryColor: kDarkPrimary,
  scaffoldBackgroundColor: kDarkPrimary,
  appBarTheme: const AppBarTheme(backgroundColor: kDarkPrimary, elevation: 0),
  textTheme: const TextTheme(
    bodyLarge: TextStyle(
      color: kDarkText,
      fontSize: 18.0,
      fontFamily: 'BoldPixels',
    ),
    bodyMedium: TextStyle(
      color: kDarkText,
      fontSize: 16.0,
      fontFamily: 'BoldPixels',
    ),
    headlineLarge: TextStyle(
      color: kDarkText,
      fontSize: 28.0,
      fontFamily: 'BoldPixels',
    ),
    headlineMedium: TextStyle(
      color: kDarkText,
      fontSize: 22.0,
      fontFamily: 'BoldPixels',
    ),
    headlineSmall: TextStyle(
      color: kDarkText,
      fontSize: 20.0,
      fontFamily: 'BoldPixels',
    ),
    labelLarge: TextStyle(
      color: kDarkText,
      fontSize: 16.0,
      fontFamily: 'BoldPixels',
    ),
  ),
  colorScheme: ColorScheme.dark(primary: kDarkPrimary, secondary: kDarkAccent),
);
