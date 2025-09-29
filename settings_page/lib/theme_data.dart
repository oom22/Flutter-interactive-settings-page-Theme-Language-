import 'package:flutter/material.dart';

ThemeData lightTheme = ThemeData(
  appBarTheme: AppBarTheme(backgroundColor: Colors.white),
  scaffoldBackgroundColor: Colors.white,
  brightness: Brightness.light,
  primaryColor: Colors.white,
  listTileTheme: ListTileThemeData(tileColor: Colors.white),
  textTheme: TextTheme(
    displayMedium: TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w400,
      fontSize: 20,
    ),
  ),
);

ThemeData darkTheme = ThemeData(
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.black,
    titleTextStyle: TextStyle(color: Colors.white),
  ),
  scaffoldBackgroundColor: Colors.black,
  brightness: Brightness.light,
  primaryColor: Colors.black,
  listTileTheme: ListTileThemeData(tileColor: Colors.black),
  textTheme: TextTheme(
    displayMedium: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w400,
      fontSize: 20,
    ),
  ),
);
