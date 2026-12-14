import 'package:flutter/material.dart';
import 'package:midexams/screens/catogrey_screen.dart';
import 'package:midexams/service/init_getit.dart';
import 'package:midexams/service/navigation_service.dart';

 void main() {
    satUpLocator();
    runApp(
      MaterialApp(
        home: CategoriesScreen(),
        debugShowCheckedModeBanner: false,
        navigatorKey: getIt<NavigationService>().navigatorKey,
      ),
    );
  }


