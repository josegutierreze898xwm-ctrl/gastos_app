import 'package:flutter/material.dart';

class ReportePantalla extends StatefulWidget {
  const ReportePantalla({super.key});

  @override
  State<ReportePantalla> createState() => _ReportePantallaState();
}

class _ReportePantallaState extends State<ReportePantalla> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('REPORTE'),
      ),
      body: Container(),
    );
  }
}