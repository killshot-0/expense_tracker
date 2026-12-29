import 'package:material_ui/material_ui.dart';

final themeMode = ValueNotifier<ThemeMode>(ThemeMode.system);

final theme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,
    colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.white,
        surface: Colors.white,
        primary: Colors.black,
        onPrimary: Colors.white,
        onSurface: Colors.black,
    ),
    textTheme: const TextTheme(
        headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Color(0xFF121116),
        ),
        titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Color(0xFF121116),
        ),
        bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.5,
        color: Color(0xFF121116),
        ),
        bodySmall: TextStyle(
        fontSize: 11,
        height: 1.2,
        color: Color.fromARGB(255, 37, 36, 45),
        ),
    )
);

final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,
    cardTheme: const CardThemeData(
        color: Color(0xFF121212),
        elevation: 4,
        shadowColor: Colors.blue,
        shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
            side: BorderSide(
                color: Color(0xFF333333),
                width: 1,
            ),
        ),

        margin: EdgeInsets.symmetric(
            horizontal: 8,
            vertical: 8,
        ),
    ),
    appBarTheme: AppBarThemeData(
        backgroundColor: Color.fromARGB(255, 31, 31, 31),
        foregroundColor: Colors.white,
        elevation: 0,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        scrolledUnderElevation: 0,
        toolbarHeight: 60,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.black,
        titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
        ),
    ),
    navigationBarTheme:  NavigationBarThemeData(
        backgroundColor: Color.fromARGB(255, 31, 31, 31),
        indicatorColor: Colors.black,
        indicatorShape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(60),
        ),
        elevation: 4,
        shadowColor: Colors.blue,
        surfaceTintColor: Colors.transparent,
        overlayColor: WidgetStatePropertyAll(
            Colors.white.withValues(alpha: 0.08),
        ),
    ),
    colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.black, 
        brightness: Brightness.dark,
        surface: Colors.black,
        primary: Colors.white,
        secondary: Color(0xFF333333), 
        onSurface: Colors.white,
        onPrimary: Colors.black,
        onSecondary: Colors.white,
        ),
    textTheme: const TextTheme(
        headlineLarge: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: Color(0xFFF7F6FB),
        ),
        titleLarge: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Color(0xFFF7F6FB),
        ),
        bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.5,
        color: Color(0xFFF7F6FB),
        ),
        bodySmall: TextStyle(
        fontSize: 11,
        height: 1.2,
        color: Color.fromARGB(255, 157, 157, 157),
        ),
    )
);