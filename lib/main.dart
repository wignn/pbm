import 'package:android/routes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    onGenerateRoute: RouteGenerator.generateRoute,
  ));
}