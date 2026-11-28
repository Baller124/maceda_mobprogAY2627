import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_application_1/constants.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_application_1/screens/newsfeed_screen.dart';

void main() => runApp(const TiptapNoknakBookApp());

class TiptapNoknakBookApp extends StatelessWidget {
  const TiptapNoknakBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: APP_NAME,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              brightness: Brightness.dark,
              seedColor: FB_PRIMARY,
              primary: FB_PRIMARY,
              onPrimary: FB_BACKGROUND,
              secondary: FB_SECONDARY,
              onSecondary: FB_BACKGROUND,
              surface: FB_SURFACE,
              onSurface: FB_LIGHT_PRIMARY,
            ),
            scaffoldBackgroundColor: FB_BACKGROUND,
            cardColor: FB_SURFACE,
            dividerColor: FB_DARK_PRIMARY,
            appBarTheme: const AppBarTheme(
              backgroundColor: FB_BACKGROUND,
              foregroundColor: FB_LIGHT_PRIMARY,
              surfaceTintColor: Colors.transparent,
            ),
            bottomNavigationBarTheme: const BottomNavigationBarThemeData(
              backgroundColor: FB_SURFACE,
              selectedItemColor: FB_SECONDARY,
              unselectedItemColor: FB_LIGHT_PRIMARY,
            ),
          ),
          initialRoute: '/home',
          routes: {
            '/newsfeed': (context) => const NewsFeedScreen(),
            '/home': (context) => const HomeScreen(),
          },
        );
      },
    );
  }
}
