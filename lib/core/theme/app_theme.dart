import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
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

    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.white,
    dividerColor: AppColors.teal,
    primaryColor: AppColors.teal,
    primaryColorDark: AppColors.dark,

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.white,
      foregroundColor: AppColors.teal,
      centerTitle: true,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: AppColors.teal, // عكس الفاتح
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: AppColors.cloudi), // أيقونات أبيض
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.teal;
        }
        return AppColors.gray;
      }),
      overlayColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.hovered)) {
          return AppColors.gray;
        }
        return Colors.transparent;
      }),
    ),
    primaryTextTheme: const TextTheme(
      titleMedium: TextStyle(
          color: AppColors.gray, fontSize: 16, fontWeight: FontWeight.w500),
    ),
    bottomAppBarTheme: BottomAppBarThemeData(color: AppColors.dark, elevation: 5),
    iconTheme: IconThemeData(color: AppColors.white),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: AppColors.dark,
        fontSize: 40,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
          fontSize: 40,
          height: 1,
          fontWeight: FontWeight.bold,
          color: AppColors.dark),
      titleMedium: TextStyle(
          color: AppColors.white, fontSize: 26, fontWeight: FontWeight.bold),
        titleSmall: TextStyle(
          color: AppColors.dark, fontSize: 16, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(
          color: AppColors.dark, fontSize: 16, fontWeight: FontWeight.w500),
      bodyMedium: TextStyle(
          color: AppColors.teal, fontSize: 14, fontWeight: FontWeight.w500),
      bodySmall: TextStyle(
          color: AppColors.dark, fontSize: 12, fontWeight: FontWeight.w500),
      labelLarge: TextStyle(
          color: AppColors.dark, fontSize: 24, fontWeight: FontWeight.bold),
      labelMedium: TextStyle(
          color: AppColors.dark, fontSize: 20, fontWeight: FontWeight.bold),
      labelSmall: TextStyle(
          color: AppColors.dark, fontSize: 16, fontWeight: FontWeight.bold),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.teal,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.teal,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    ),
    dropdownMenuTheme: DropdownMenuThemeData(
      inputDecorationTheme: InputDecorationTheme(
        floatingLabelStyle: TextStyle(
          color: AppColors.dark, // أو أي لون يناسبك
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
        filled: true,
        fillColor: AppColors.cloudi,
        labelStyle: const TextStyle(
          color: AppColors.dark,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.gray),
        ),
      ),
      menuStyle: MenuStyle(
        backgroundColor: WidgetStateProperty.all(AppColors.white),
        surfaceTintColor: WidgetStateProperty.all(AppColors.teal),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      textStyle: const TextStyle(color: AppColors.dark, fontSize: 16),
    ),

    textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
            foregroundColor: AppColors.teal,
            textStyle: const TextStyle(
                color: AppColors.teal,
                decoration: TextDecoration.underline,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                fontSize: 20))),
    inputDecorationTheme: InputDecorationTheme(
        prefixIconColor: AppColors.gray,
        suffixIconColor: AppColors.gray,
        hintStyle: const TextStyle(
            fontSize: 16, color: AppColors.gray, fontWeight: FontWeight.w500),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.gray, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.gray, width: 1),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.gray, width: 1),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.red, width: 1),
        )),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.white,
      selectedItemColor: AppColors.teal,
      selectedLabelStyle: TextStyle(
        color: AppColors.teal,
      ),
      unselectedItemColor: AppColors.dark,
    ),
    // floatingActionButtonTheme: FloatingActionButtonThemeData(
    //   backgroundColor: AppColors.purple,
    //   shape: CircleBorder(
    //     side: BorderSide(color: AppColors.white, width: 5),
    //)   ),
  );

  static ThemeData darkTheme = ThemeData(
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
      scaffoldBackgroundColor: AppColors.dark,
    dividerColor: AppColors.teal,
    dividerTheme: const DividerThemeData(
      color: AppColors.teal,
    ),
      bottomAppBarTheme: BottomAppBarThemeData(color: AppColors.teal, elevation: 5),
    iconTheme: IconThemeData(color: AppColors.dark),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
          return AppColors.teal;
        }
          return AppColors.white;
        }),
        overlayColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.hovered)) {
            return AppColors.white;
          }
          return Colors.transparent;
        }),
      ),
    dropdownMenuTheme: DropdownMenuThemeData(
      inputDecorationTheme: InputDecorationTheme(
        labelStyle: const TextStyle(
          color: AppColors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.white),
        ),
      ),
      menuStyle: MenuStyle(
        backgroundColor: WidgetStateProperty.all(AppColors.dark),
        surfaceTintColor: WidgetStateProperty.all(AppColors.teal),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      textStyle: const TextStyle(color: AppColors.white, fontSize: 16),
    ),

    appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.dark,
        foregroundColor: AppColors.cloudi,
        centerTitle: true,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.dark)),
    primaryColor: AppColors.teal,
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        color: AppColors.dark,
        fontSize: 40,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        color: AppColors.cloudi,
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
      titleMedium: TextStyle(
          color: AppColors.gray, fontSize: 26, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(
            color: AppColors.white,
            fontSize: 16,
            fontWeight: FontWeight.w500),
        bodyMedium: TextStyle(
          color: AppColors.teal, fontSize: 14, fontWeight: FontWeight.w500),
        bodySmall: TextStyle(
            color: AppColors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500),
        titleSmall: TextStyle(
          color: AppColors.white, fontSize: 16, fontWeight: FontWeight.w500),
      labelLarge: TextStyle(
          color: AppColors.white, fontSize: 24, fontWeight: FontWeight.bold),
      labelMedium: TextStyle(
          color: AppColors.white, fontSize: 20, fontWeight: FontWeight.bold),
      labelSmall: TextStyle(
          color: AppColors.white, fontSize: 16, fontWeight: FontWeight.bold),
    ),
    primaryTextTheme: const TextTheme(
        titleMedium: TextStyle(
          color: AppColors.gray, fontSize: 16, fontWeight: FontWeight.w500),
      titleSmall: TextStyle(
          color: AppColors.white, fontSize: 16, fontWeight: FontWeight.w500),
    ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
        backgroundColor: AppColors.teal,
        foregroundColor: AppColors.dark,
        padding: const EdgeInsets.all(16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: AppColors.teal,
            textStyle: const TextStyle(
                color: AppColors.teal,
                decoration: TextDecoration.underline,
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.bold,
                  fontSize: 20))),
      inputDecorationTheme: InputDecorationTheme(
        prefixIconColor: AppColors.white,
        suffixIconColor: AppColors.white,
        hintStyle: const TextStyle(
            fontSize: 16,
            color: AppColors.white,
            fontWeight: FontWeight.w500),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.teal, width: 1),
      ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.teal, width: 1),
      ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.teal, width: 1),
      ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.red, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.red, width: 1),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.dark,
      selectedItemColor: AppColors.teal,
      selectedLabelStyle: TextStyle(
        color: AppColors.dark,
        ),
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
