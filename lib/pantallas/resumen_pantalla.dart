import 'package:flutter/material.dart';
import 'package:flutter_gastos_diarios/servicos/database_helper.dart';

class ResumenPantalla extends StatefulWidget {
  const ResumenPantalla({super.key});

  @override
  State<ResumenPantalla> createState() => _ResumenPantallaState();
}

class _ResumenPantallaState extends State<ResumenPantalla> {
 //funcion que se activa al momento de ingresar a la pantalla de resumen
//buscar cuantos registros existen en la tabla gastos y los guarda en la variable totalREgistros
late Future<List<num>> _datosFuture;


@override
void initState(){
  super.initState();
  _datosFuture = _cargar();
}


Future<List<num>> _cargar() async {
  final totalRegistros = await DatabaseHelper.instance.obtenerTotalRegistros();
  return [totalRegistros];
}



  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _datosFuture,
      builder: (context, snap) {
        if (!snap.hasData){
          return const Center(child: CircularProgressIndicator());
          
        }
        
        final [tottalRegistros] = snap.data!;



        return ListView(
          children: [

Card(
          color: Colors.amber,
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding:  EdgeInsets.all(20.0),
            child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Row(
               children: [
                  Container(
              padding:  EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child:  Icon(
                Icons.attach_money_rounded,
                color: Color(0xFF853f2d),
                size: 42,
              ),
            ),
            SizedBox(width: 30,),
                 Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GASTOS DE ALIMENTO',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8),
                    
                  ],
                             ),
               ],
             ),
           
          ],
        ),
      ),
    ),


Card(
          color: Colors.amber,
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding:  EdgeInsets.all(20.0),
            child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Row(
               children: [
                  Container(
              padding:  EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child:  Icon(
                Icons.attach_money_rounded,
                color: Color(0xFF853f2d),
                size: 42,
              ),
            ),
            SizedBox(width: 30,),
                 Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'GASTOS DE VESTIMENTA',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8),
                    
                  ],
                             ),
               ],
             ),
           
          ],
        ),
      ),
    ),

Card(
          color: Colors.amber,
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding:  EdgeInsets.all(20.0),
            child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Row(
               children: [
                  Container(
              padding:  EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child:  Icon(
                Icons.attach_money_rounded,
                color: Color(0xFF853f2d),
                size: 42,
              ),
            ),
            SizedBox(width: 30,),
                 Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'TOTAL REGISTROS',
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('$tottalRegistros',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                             ),
               ],
             ),
           
          ],
        ),
      ),
    ),
         
         
         
          ],
        );
  });
  }
}