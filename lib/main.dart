import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:clot/const/theme/AppTheme.dart';

import 'package:clot/screens/main_screen.dart';
import 'package:clot/screens/noinet.dart';
import 'package:clot/screens/onborging.dart';
import 'package:clot/service/get_storage_service.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

bool isOpen = false;
void main() async {
  await GetStorage.init();
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey();
  @override
  void initState() {
    super.initState();

    Connectivity().onConnectivityChanged.listen((status) {
      if (status.contains(ConnectivityResult.none)) {
        Navigator.push(
          _navigatorKey.currentContext!,
          MaterialPageRoute(builder: (context) => Noinet()),
        );
        isOpen = true;
      } else {
        if (isOpen == true) {
          Navigator.pop(_navigatorKey.currentContext!);
        }
      }
    });
  }

  void showInet() {
    isOpen = true;
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveTheme(
      light: AppTheme.light,
      dark: AppTheme.dark,
      initial: AdaptiveThemeMode.light,
      builder: (light, dark) => MaterialApp(
        navigatorKey: _navigatorKey,
        debugShowCheckedModeBanner: false,
        title: 'home w',
        theme: light,
        darkTheme: dark,
        home: GetStorageService.readData('genter') != null
            ? Onborging()
            : MainScreen(),
      ),
    );
  }
}
