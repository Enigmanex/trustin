// bottom_nav_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class BottomNavScreen extends StatelessWidget {
  var selectedIndex = 0.obs;

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }

  final List<Widget> pages = [
    // HomeScreen(), ChanllengesScreen(), SportsScreen(), DonateScreen(), BalanceScreen()
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: pages[selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: selectedIndex.value,
          selectedLabelStyle: TextStyle(),
          onTap: changeTabIndex,
          selectedItemColor: Color(0xff33A45D),
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(icon: SvgPicture.asset('assets/svgs/home.svg', color: selectedIndex.value == 0 ? Color(0xff33A45D) : null), label: 'Home'),
            BottomNavigationBarItem(icon: SvgPicture.asset('assets/svgs/challenges.svg', color: selectedIndex.value == 1 ? Color(0xff33A45D) : null), label: 'Challenges'),
            BottomNavigationBarItem(icon: SvgPicture.asset('assets/svgs/sports.svg', color: selectedIndex.value == 2 ? Color(0xff33A45D) : null), label: 'Sports'),
            BottomNavigationBarItem(icon: SvgPicture.asset('assets/svgs/donate.svg', color: selectedIndex.value == 3 ? Color(0xff33A45D) : null), label: 'Donate'),
            BottomNavigationBarItem(icon: SvgPicture.asset('assets/svgs/balance.svg', color: selectedIndex.value == 4 ? Color(0xff33A45D) : null), label: 'Balance'),
          ],
        ),
      ),
    );
  }
}
