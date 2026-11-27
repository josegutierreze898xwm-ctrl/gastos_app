import 'package:flutter/material.dart';
import 'package:flutter_gastos_diarios/pantallas/gastos_pantalla.dart';
import 'package:flutter_gastos_diarios/pantallas/reporte_pantalla.dart';
import 'package:flutter_gastos_diarios/pantallas/resumen_pantalla.dart';

class PrincipalPantalla extends StatefulWidget {
  const PrincipalPantalla({super.key});

  @override
  State<PrincipalPantalla> createState() => _PrincipalPantallaState();
}

class _PrincipalPantallaState extends State<PrincipalPantalla> {
   int _indicePantalla = 0;
  final List<Widget> _listaPantallas = const [
    ResumenPantalla(),
    GastosPantalla(),
    ReportePantalla()
    
      ];

  final List<GlobalKey<NavigatorState>> _navegacionGlobal =[
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
    GlobalKey<NavigatorState>(),
  ];                     
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _listaPantallas[_indicePantalla],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indicePantalla,
        type: BottomNavigationBarType.fixed,
          onTap: (i) => setState(() {
            _indicePantalla = i;
          }),
        items:  [
        ////primer icono del menu
          BottomNavigationBarItem(
            icon: Icon(Icons.article_outlined, size: 25,),
            activeIcon: Icon(Icons.article_rounded, size: 35,),
            label: "Resumen"
            ),
            BottomNavigationBarItem(
            icon: Icon(Icons.add_shopping_cart_outlined, size: 25,),
            activeIcon: Icon(Icons.add_shopping_cart_rounded, size: 35,),
            label: "Gastos"
            ),

            BottomNavigationBarItem(
            icon: Icon(Icons.report_outlined, size: 25,),
            activeIcon: Icon(Icons.report_rounded, size: 35,),
            label: 'Reporte'),

        ],
      )

    );
  }
}