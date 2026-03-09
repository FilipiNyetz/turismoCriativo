import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:testes_permissoes/view/achievements/achievements_view.dart';
import 'package:testes_permissoes/view/core/app_colors.dart';
import 'package:testes_permissoes/view/splash/permission_screen.dart';
import 'package:testes_permissoes/viewModel/achievement_viewModel.dart';
import 'package:testes_permissoes/viewModel/challenge_viewModel.dart';
import 'package:testes_permissoes/viewModel/permission_viewModel.dart';
import 'package:testes_permissoes/viewModel/validation_viewModel.dart';
import 'package:testes_permissoes/viewModel/touristSpots_viewModel.dart';
import 'viewModel/camera_viewModel.dart';
import 'viewModel/location_viewModel.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PermissionViewModel()),
        ChangeNotifierProvider(create: (_) => CameraViewModel()),
        ChangeNotifierProvider(create: (_) => LocationViewModel()),
        ChangeNotifierProvider(create: (_) => ValidationViewModel()),
        ChangeNotifierProvider(create: (_) => ChallengeViewModel()),
        ChangeNotifierProvider(create: (_) => TouristspotsViewmodel()),
        ChangeNotifierProvider(create: (_) => AchievementViewmodel()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: _buildTheme(),
        home: const PermissionScreen(),
        routes: {
          '/achievements': (context) => const AchievementsView(),
        },
      ),
    ),
  );
}

ThemeData _buildTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      foregroundColor: AppColors.textPrimary,
      titleTextStyle: TextStyle(
        color: AppColors.textPrimary,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textLight,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: Colors.transparent,
      modalBackgroundColor: Colors.transparent,
    ),
  );
}
