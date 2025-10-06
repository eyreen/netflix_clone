// TERM: import - Brings in code from other files/packages so we can use them
// Import Flutter's material design widgets (buttons, colors, layouts, etc.)
import 'package:flutter/material.dart';
// TERM: services - Package for controlling system UI (status bar, navigation bar)
import 'package:flutter/services.dart';
// Import our custom home screen
import 'screens/home_screen.dart';

// TERM: main() - The starting point of every Flutter app. This runs first when app launches
void main() {
  // TERM: WidgetsFlutterBinding.ensureInitialized() - Makes sure Flutter is ready before we configure it
  // WHAT IT DOES: Required when using native features (like SystemChrome) before runApp()
  WidgetsFlutterBinding.ensureInitialized();

  // TERM: SystemChrome - Controls system UI elements (status bar, navigation bar, orientation)
  // WHAT IT DOES: Customize the Android/iOS system bars to match Netflix's dark theme
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      // WHAT IT DOES: Make status bar background transparent (shows our app content behind it)
      statusBarColor: Colors.transparent,
      // WHAT IT DOES: Use light-colored icons (white) in status bar (for dark backgrounds)
      statusBarIconBrightness: Brightness.light,
      // WHAT IT DOES: Make navigation bar (bottom bar on Android) black
      systemNavigationBarColor: Colors.black,
      // WHAT IT DOES: Use light-colored icons in navigation bar
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // TERM: runApp() - Tells Flutter to start the app and display our widget tree
  runApp(const NetflixCloneApp());
}

// TERM: StatelessWidget - A widget that doesn't change once it's built
// This is the root widget of our entire app
class NetflixCloneApp extends StatelessWidget {
  // TERM: Key? - Optional unique identifier for widgets (? means it can be null)
  // TERM: super(key: key) - Passes the key to the parent class (StatelessWidget)
  const NetflixCloneApp({Key? key}) : super(key: key);

  // TERM: @override - We're replacing the build method from StatelessWidget
  // TERM: Widget - The basic building block of Flutter UI
  // TERM: BuildContext - Information about where this widget is in the widget tree
  @override
  Widget build(BuildContext context) {
    // TERM: MaterialApp - Root widget that provides Material Design to the whole app
    return MaterialApp(
      // WHAT IT DOES: Sets the app name (shows in task manager)
      title: 'Netflix Clone',
      // WHAT IT DOES: Hides the "DEBUG" banner in the top-right corner
      debugShowCheckedModeBanner: false,
      // TERM: theme - Defines colors, fonts, and styles for the entire app
      theme: ThemeData(
        // WHAT IT DOES: Sets the app to dark mode (Netflix uses dark theme)
        brightness: Brightness.dark,
        // WHAT IT DOES: Main app color (black like Netflix)
        primaryColor: Colors.black,
        // WHAT IT DOES: Background color for all screens
        scaffoldBackgroundColor: Colors.black,
        // TERM: colorScheme - A set of colors that work well together
        colorScheme: const ColorScheme.dark(
          primary: Colors.red,           // Netflix red for buttons, highlights
          secondary: Colors.white,       // White for secondary elements
          background: Colors.black,      // Black background
        ),
        // TERM: appBarTheme - Styling for the top bar of screens
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,  // Transparent so content shows through
          elevation: 0,                          // No shadow under the app bar
          iconTheme: IconThemeData(color: Colors.white),  // White icons
        ),
        // WHAT IT DOES: Sets the default font for all text in the app
        fontFamily: 'Roboto',
        // TERM: textTheme - Defines different text styles used throughout the app
        textTheme: const TextTheme(
          // TERM: displayLarge - For big titles (like movie titles)
          displayLarge: TextStyle(
            fontSize: 32,                    // Very large text (32 pixels)
            fontWeight: FontWeight.bold,     // Bold text
            color: Colors.white,             // White color
          ),
          // TERM: displayMedium - For medium-sized headers (like category names)
          displayMedium: TextStyle(
            fontSize: 24,                    // Large text (24 pixels)
            fontWeight: FontWeight.bold,     // Bold text
            color: Colors.white,             // White color
          ),
          // TERM: bodyLarge - For regular body text (like descriptions)
          bodyLarge: TextStyle(
            fontSize: 16,                    // Normal text size (16 pixels)
            color: Colors.white,             // White color
          ),
          // TERM: bodyMedium - For smaller body text (like metadata)
          bodyMedium: TextStyle(
            fontSize: 14,                    // Smaller text (14 pixels)
            color: Colors.white70,           // Slightly transparent white (70% opacity)
          ),
        ),
      ),
      // WHAT IT DOES: Sets the first screen to show when app opens
      home: const HomeScreen(),
    );
  }
}
