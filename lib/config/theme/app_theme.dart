import 'package:flutter/material.dart';

const colorList = <Color>[Colors.teal, Colors.blue, Colors.red, Colors.yellow];

class AppTheme {
  final int selectColor;

  AppTheme({ 
    this.selectColor = 0 
    }): assert (selectColor >= 0, 'Selected Color Must Be Greater Than 0'),
    assert (selectColor < colorList.length, 'Selected Color Must Be Less Or Equals Than ${ colorList.length }');

    ThemeData getTheme() => ThemeData(
      useMaterial3: true,
      colorSchemeSeed: colorList[ selectColor ],
      appBarTheme: AppBarTheme(
        centerTitle: true,
      )
    );
}
