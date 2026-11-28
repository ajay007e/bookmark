import 'package:flutter/material.dart';

/// The light and dark look of the app, coloured from the accent colour.
ThemeData buildLightTheme(Color seed) =>
    ThemeData(colorSchemeSeed: seed, useMaterial3: true);

ThemeData buildDarkTheme(Color seed) => ThemeData(
  colorSchemeSeed: seed,
  brightness: Brightness.dark,
  useMaterial3: true,
);
