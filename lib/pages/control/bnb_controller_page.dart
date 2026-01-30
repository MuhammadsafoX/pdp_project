import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pdp_academy/pages/home/home_page.dart';
import 'package:pdp_academy/pages/level/level_page.dart';
import 'package:pdp_academy/pages/profile/profile_page.dart';

class BnbControllerPage extends StatefulWidget {
  const BnbControllerPage({super.key});

  @override
  State<BnbControllerPage> createState() => _BnbControllerPageState();
}

class _BnbControllerPageState extends State<BnbControllerPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    LevelPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
        child: Container(
          height: 72,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(32),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(
                icon: FontAwesomeIcons.house,
                index: 0,
              ),
              _navItem(
                icon: FontAwesomeIcons.chartSimple,
                index: 1,
              ),
              _navItem(
                icon: FontAwesomeIcons.user,
                index: 2,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem({
    required IconData icon,
    required int index,
  }) {
    final bool isActive = _currentIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        child: FaIcon(
          icon,
          size: 24,
          color: isActive ? const Color(0xff00B533) : Colors.black,
        ),
      ),
    );
  }
}
