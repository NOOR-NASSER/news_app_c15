import 'package:flutter/material.dart';
import 'package:news/ui/utilts/app_assets.dart';

class ThemeProvider extends ChangeNotifier{
  var themeMode = ThemeMode.dark ;

  String get providerSplashMode =>  themeMode == ThemeMode.light
      ? AppAssets.splashLight
      : AppAssets.splashDark;

  bool get isDarkMode => themeMode == ThemeMode.dark;

  void changeTheme(ThemeMode newMode){
   themeMode = newMode ;

    notifyListeners();

  }
}