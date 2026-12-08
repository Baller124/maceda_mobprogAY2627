import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import './newsfeed_screen.dart';
import './notification_screen.dart';
import './profile_screen.dart';
import '../widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();
  static const _appBarTitles = [APP_NAME, 'Notifications', PROFILE_NAME];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _selectedIndex == 2
            ? FB_PROFILE_CHROME
            : FB_BACKGROUND,
        foregroundColor: _selectedIndex == 2
            ? FB_PROFILE_PRIMARY
            : FB_LIGHT_PRIMARY,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: _selectedIndex == 2
            ? SystemUiOverlayStyle.dark
            : SystemUiOverlayStyle.light,
        shadowColor: FB_DARK_PRIMARY,
        elevation: 2,
        title: CustomText(
          text: _appBarTitles[_selectedIndex],
          fontSize: ScreenUtil().setSp(25),
          color: _selectedIndex == 2
              ? FB_PROFILE_PRIMARY
              : _selectedIndex == 0
              ? FB_PRIMARY
              : FB_LIGHT_PRIMARY,
          fontFamily: _selectedIndex == 0 ? 'Klavika' : 'Frutiger',
          fontWeight: _selectedIndex == 2 ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      body: PageView(
        controller: _pageController,
        children: const <Widget>[
          NewsFeedScreen(),
          NotificationScreen(),
          ProfileScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: _selectedIndex == 2
            ? FB_PROFILE_PRIMARY
            : FB_PRIMARY,
        unselectedItemColor: _selectedIndex == 2
            ? FB_PROFILE_MUTED
            : FB_LIGHT_PRIMARY,
        backgroundColor: _selectedIndex == 2 ? FB_PROFILE_CHROME : FB_SURFACE,
        selectedIconTheme: IconThemeData(
          color: _selectedIndex == 2 ? FB_PROFILE_PRIMARY : FB_PRIMARY,
          size: 26,
        ),
        unselectedIconTheme: IconThemeData(
          color: _selectedIndex == 2 ? FB_PROFILE_MUTED : FB_LIGHT_PRIMARY,
          size: 26,
        ),
        currentIndex: _selectedIndex,
      ),
    );
  }

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }
}
