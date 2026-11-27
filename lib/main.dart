import 'package:flutter/material.dart';
import 'package:flutter_gastos_diarios/TEMAS/app_teme.dart';
import 'package:flutter_gastos_diarios/pantallas/principal_pantalla.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      theme: AppTheme.temaPrincipal,
      home: PrincipalPantalla()
    );
  }
}
