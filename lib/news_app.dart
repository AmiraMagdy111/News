
import 'package:evently/core/routing/routes.dart';
import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'config/theme/theme_manager.dart';
import 'core/routing/app_routing.dart';
import 'l10n/app_localizations.dart';

class NewsApp extends StatelessWidget {
  final AppRouter appRouter;

  const NewsApp({super.key, required this.appRouter});

  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize:Size(393, 841) ,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context,_)=> MaterialApp(
          theme: ThemeManager.light,
          darkTheme: ThemeManager.dark,
          themeMode: ThemeMode.light,
        // themeProvider.currentTheme,
          debugShowCheckedModeBanner: false,
          initialRoute:Routes.homeScreen,
          //FirebaseAuth.instance.currentUser == null ?  Routes.loginScreen: Routes.homeScreen,
          onGenerateRoute: appRouter.generateRoute,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: [
            Locale('en'), // English
            Locale('ar'), // Spanish
          ],
          locale: Locale("en"),
          //Locale(languageProvider.currentLocal)
      ),

    );
  }
}

