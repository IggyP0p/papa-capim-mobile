import 'package:flutter/material.dart';
import 'app_colors.dart';
/*
    Criando um app theme customizado para o papa capim
*/
class AppTheme {
    static ThemeData darkTheme = ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,

        colorScheme: const ColorScheme.dark(
            primary: AppColors.highlight,
            secondary: AppColors.accent,
            surface: AppColors.foreground,
        ),

        appBarTheme: const AppBarTheme(
            backgroundColor: AppColors.background,
            foregroundColor: AppColors.primary,
            elevation: 0,
        ),

        textTheme: const TextTheme(
            bodyLarge: TextStyle(color: AppColors.primary),
            bodyMedium: TextStyle(color: AppColors.secondary),
        ),
    );
}
