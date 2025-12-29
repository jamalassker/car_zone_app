import 'package:car_zone/ui/screens/profile_screen.dart';
import 'package:flutter/material.dart';

import '../../constants/constants.dart';
import '../../models/product.dart';
import '../components/custom_drawer.dart';
import 'add_car_screen.dart';
import 'favorite_screen.dart';
import 'home_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedScreenIndex = 0;
  String searchText = "لاتوجد نتائج لعرضها";
  late List<Product> Function(SORTBYOPTIONS) sortTypeFunction;
  List<Product> list = [];
  late int selectedIndex = 0;
  bool search = false;

  final screens = [
    HomeScreen(type: true),
    FavoiriteScreen(isFav: true),

    ProfileScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Constants.mainColor,
      drawer: CustomDrawer(),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: screens[selectedScreenIndex],
      ),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: Constants.appBarColor,
          indicatorColor: isDark ? Colors.white24 : Colors.black12,
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((
            Set<WidgetState> states,
          ) {
            final bool isSelected = states.contains(WidgetState.selected);
            return TextStyle(fontWeight: FontWeight.bold, color: Colors.white);
          }),
        ),
        child: NavigationBar(
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          selectedIndex: selectedScreenIndex,
          onDestinationSelected: (index) {
            setState(() {
              selectedScreenIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined, color: Colors.white),

              label: "الرئيسية",
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border_outlined, color: Colors.white),

              label: "المفضلة",
            ),
            NavigationDestination(
              icon: Icon(Icons.person_off_outlined, color: Colors.white),
              label: "صفحة الحساب",
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.yellow.shade600,
        focusColor: Colors.blue,
        child: Icon(Icons.add_circle),
        onPressed: () async {
          Navigator.pushNamed(
            context,
            'add',
            arguments: AddCarScreen(dropdownMenuEntriesforYemeniProvinces: []),
          );
        },
      ),
    );
  }
}
