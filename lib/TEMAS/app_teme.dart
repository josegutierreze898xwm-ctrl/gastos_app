import 'package:flutter/material.dart';

class AppTheme {

   static const Color _negroprincipal= Colors.black;
  static const Color _amarilloprincipal= Color.fromARGB(255, 156, 156, 6);
  static const Color _blancoprincipal = Colors.white;
  static const Color _naranjaprincipal = Colors.deepOrange;



  static ThemeData get temaPrincipal{
    final colorSheme=  ColorScheme.fromSeed(
      seedColor: _negroprincipal,
      primary: _negroprincipal,
      secondary: _amarilloprincipal,
      onSecondary: _naranjaprincipal);



      
    return ThemeData(
    


      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: _negroprincipal,
        selectedItemColor: _naranjaprincipal,
        unselectedItemColor: Colors.white
      ),



  
  
  
appBarTheme: AppBarTheme(
      backgroundColor: colorSheme.primary,
      foregroundColor: Colors.amberAccent,
      centerTitle: true,
      elevation: 12,
      shadowColor: Colors.black54,
     
      iconTheme: IconThemeData(
        color: Color(0xFFf59e0b),
        size: 28
    ),
    
    actionsIconTheme: IconThemeData(
      color: Colors.white,
      size: 26
    ),
    

    
    titleTextStyle: TextStyle(
      letterSpacing: 10,
      fontSize: 25,
      fontWeight: FontWeight.bold,
      color: colorSheme.onSecondary
    )
    ),
    
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Color(0xFFf59e0b),
      foregroundColor: Color(0xFF1e293b),
      elevation: 12,
      focusElevation: 8,
      highlightElevation: 12,
      iconSize: 30,
      shape:
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16), // O BorderRadius.only(...)
        side: BorderSide(color: Color(0xFF1e293b), width: 2), // Borde opcional
      )
          )

          );
        }
      }
