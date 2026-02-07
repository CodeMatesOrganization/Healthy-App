import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: AppColors.teal,
      secondary: AppColors.teal,
      surface: AppColors.white,
    ),

    dividerColor: AppColors.teal,
    scaffoldBackgroundColor: AppColors.white,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.teal,
      centerTitle: true,
      elevation: 0,
    ),

    iconTheme: IconThemeData(color: AppColors.cloudi),

    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: AppColors.dark,
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        fontSize: 24,
        height: 1,
        fontWeight: FontWeight.bold,
        color: AppColors.dark,
      ),
      titleMedium: TextStyle(
        color: AppColors.white,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        color: AppColors.dark,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(color: AppColors.dark, fontSize: 16),
      bodyMedium: TextStyle(color: AppColors.teal, fontSize: 14),
      bodySmall: TextStyle(color: AppColors.dark, fontSize: 12),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.teal,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
        padding: const EdgeInsets.all(16),
      ),
    ),

    tabBarTheme: TabBarThemeData(
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: AppColors.teal,
        border: Border.all(color: AppColors.teal),
      ),
      indicatorSize: TabBarIndicatorSize.label,
      labelColor: Colors.white,
      unselectedLabelColor: AppColors.teal,
      dividerColor: Colors.transparent,
    ),

    bottomAppBarTheme: BottomAppBarThemeData(
      color: AppColors.dark,
      elevation: 5,
    ),

    dividerTheme: const DividerThemeData(color: AppColors.teal),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.teal,
      unselectedItemColor: AppColors.dark,
    ),
    // floatingActionButtonTheme: FloatingActionButtonThemeData(
    //   backgroundColor: AppColors.purple,
    //   shape: CircleBorder(
    //     side: BorderSide(color: AppColors.white, width: 5),
    //)   ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,

    colorScheme: ColorScheme.dark(
      primary: AppColors.teal,
      secondary: AppColors.teal,
      surface: AppColors.dark,
    ),

    scaffoldBackgroundColor: AppColors.dark,
    dividerColor: AppColors.teal,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.dark,
      foregroundColor: AppColors.cloudi,
      centerTitle: true,
      elevation: 0,
    ),

    iconTheme: IconThemeData(color: AppColors.dark),

    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: AppColors.dark,
        fontSize: 26,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        color: AppColors.cloudi,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
        color: AppColors.gray,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
      titleSmall: TextStyle(
        color: AppColors.gray,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(
        color: AppColors.white,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      bodyMedium: TextStyle(
        color: AppColors.teal,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      bodySmall: TextStyle(
        color: AppColors.white,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),

    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.teal,
        foregroundColor: AppColors.dark,
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),

    tabBarTheme: TabBarThemeData(
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: AppColors.dark),
        color: AppColors.dark,
      ),
      dividerColor: Colors.transparent,
      unselectedLabelStyle: const TextStyle(color: AppColors.white),
      labelStyle: const TextStyle(color: AppColors.teal),
    ),

    bottomAppBarTheme: BottomAppBarThemeData(
      color: AppColors.teal,
      elevation: 5,
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.dark,
      selectedItemColor: AppColors.teal,
      unselectedItemColor: AppColors.white,
    ),

    // floatingActionButtonTheme: FloatingActionButtonThemeData(
    //   backgroundColor: AppColors.purple,
    //   shape: CircleBorder(
    //     side: BorderSide(color: AppColors.dark, width: 5),
    //   ),
    // )
  );
}
