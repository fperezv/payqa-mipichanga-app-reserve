import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:mi_pichanga/app/ui/partial/favorites/favorites.dart';
import 'package:mi_pichanga/app/ui/partial/maps/fields_by_maps.dart';
import 'package:mi_pichanga/app/ui/partial/my_reserves/my_reserves.dart';
import 'package:mi_pichanga/app/ui/partial/notifications/notifications.dart';
import 'package:mi_pichanga/app/ui/partial/reserve/reserve.dart';
import 'package:mi_pichanga/app/ui/view/home/home.dart';
import 'package:mi_pichanga/app/utils/resources.dart';
import 'package:mi_pichanga/app/utils/strings.dart';

enum MainItem { reserve, my_reserves, favorites, notifications }

class MainPage extends StatefulWidget {
  MainPage({this.item});

  int item;

  static Route<dynamic> route(item) =>
      MaterialPageRoute(builder: (context) => MainPage(item: item), settings: RouteSettings(name: "MainPage"));

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _itemSelectedIndex = 0;

  @override
  void initState() {
    super.initState();

    setState(() {
      _itemSelectedIndex = widget.item;
    });
  }

  @override
  Widget build(BuildContext context) {
    initializeDateFormatting("es_PE");

    return new Scaffold(
      appBar: appBar(context),
      body: SafeArea(
          child: IndexedStack(
        index: _itemSelectedIndex,
        children: [
          ReservePartial(),
          FieldsByMapsPage(index: _itemSelectedIndex),
          MyReservesPartial(index: _itemSelectedIndex),
          NotificationsPartial(index: _itemSelectedIndex),
          FavoritesPartial(index: _itemSelectedIndex),
        ],
      )),
      bottomNavigationBar: BottomNavigationBar(
          onTap: onItemTapped,
          currentIndex: _itemSelectedIndex,
          backgroundColor: Colors.black,
          type: BottomNavigationBarType.fixed,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Image.asset(Resources.magnifying_glass_home_white,
                  width: 20, height: 20),
              label: "",
              activeIcon: Image.asset(Resources.magnifying_glass_home,
                  width: 20, height: 20),
            ),
            BottomNavigationBarItem(
              icon: Image.asset(Resources.map_pin_white,
                  width: 20, height: 20),
              label: "",
              activeIcon: Image.asset(Resources.map_pin_green,
                  width: 20, height: 20),
            ),
            BottomNavigationBarItem(
                icon: Image.asset(Resources.field_home_white,
                    width: 20, height: 20),
                label: "",
                activeIcon:
                    Image.asset(Resources.field_home, width: 20, height: 20)),
            BottomNavigationBarItem(
                icon: Image.asset(Resources.bell_home_white,
                    width: 20, height: 20),
                label: "",
                activeIcon:
                Image.asset(Resources.bell_home, width: 20, height: 20)),
            BottomNavigationBarItem(
                icon: Image.asset(Resources.heart_home_white,
                    width: 20, height: 20),
                label: "",
                activeIcon:
                    Image.asset(Resources.heart_home, width: 20, height: 20)),
          ]),
    );
  }

  void onItemTapped(int index) {
    print(index);
    setState(() {
      _itemSelectedIndex = index;
    });
  }
}
