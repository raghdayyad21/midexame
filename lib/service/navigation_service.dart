import 'package:flutter/material.dart';

class NavigationService {
  late GlobalKey<NavigatorState> navigatorKey;

  NavigationService() {
    navigatorKey = GlobalKey<NavigatorState>();
  }

 navigate(Widget widget) {
  return navigatorKey.currentState?.push(
    MaterialPageRoute(builder: (context) => widget),
  );
}

navigateReplace(Widget widget) {
  return navigatorKey.currentState?.pushReplacement(
    MaterialPageRoute(builder: (context) => widget),
  );
}
Future<void> showDialog(Widget widget) async {
  await showAdaptiveDialog(
    barrierDismissible: true,
    context:  navigatorKey.currentContext!,
    builder: (context) => widget,
  );

}
Future<dynamic> showScreen(Widget page) {
  return navigatorKey.currentState!.push(
    MaterialPageRoute(builder: (_) => page),
  );
}
void showSnackbar(String message) {
  final context = navigatorKey.currentContext!;
  ScaffoldMessenger.of(context).hideCurrentMaterialBanner();
  final snackbarWidget = SnackBar(
    content: Text(
      message,
      style: const TextStyle(color: Colors.white),
    ),
  );
  ScaffoldMessenger.of(context).showSnackBar(
    snackbarWidget,
  );
}

}