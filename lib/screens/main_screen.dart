import 'package:clot/screens/dindin.dart';
import 'package:clot/screens/home_screen.dart';
import 'package:clot/screens/profile.dart';
import 'package:clot/screens/sms.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final List<Widget> pages = [HomeScreen(), Dindin(), Sms(), Profile()];
  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentPage],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            currentPage = value;
          });
        },
        currentIndex: currentPage,
        items: [
          BottomNavigationBarItem(
            label: '',
            icon: currentPage == 0
                ? SvgPicture.asset('assets/icons/home.svg')
                : SvgPicture.asset('assets/icons/home0.svg'),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: currentPage == 1
                ? SvgPicture.asset('assets/icons/dind.svg')
                : SvgPicture.asset('assets/icons/dind0i.svg'),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: currentPage == 2
                ? SvgPicture.asset('assets/icons/sms.svg')
                : SvgPicture.asset('assets/icons/sms0.svg'),
          ),
          BottomNavigationBarItem(
            label: '',
            icon: currentPage == 3
                ? SvgPicture.asset('assets/icons/profile.svg')
                : SvgPicture.asset('assets/icons/profile0.svg'),
          ),
        ],
      ),
    );
  }
}
