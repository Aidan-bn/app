import 'package:flutter/material.dart';

class GridIcons {
  List<IconData> iconList = [];
  List<IconData> getIconList() {
    iconList
      ..add(Icons.home)
      ..add(Icons.school)
      ..add(Icons.work)
      ..add(Icons.favorite)
      ..add(Icons.settings)
      ..add(Icons.star)
      ..add(Icons.shopping_cart)
      ..add(Icons.camera_alt)
      ..add(Icons.phone);
    return iconList;
  }
}
