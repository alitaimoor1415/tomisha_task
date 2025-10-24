import 'package:flutter/material.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget mobile;
  final Widget web;

  const ResponsiveBuilder({required this.mobile, required this.web, super.key});

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 700;

  @override
  Widget build(BuildContext context) {
    return isMobile(context) ? mobile : web;
  }
}
