import 'package:flutter/material.dart';
import 'package:flutter_gastos_diarios/servicos/database_helper.dart';


const List<String> categorias = [
  'Comida',
  'Salud',
  'Transporte',
  'Vestimenta',
  'Ahorro',
  'Servicios de Hogar',
  'Otros'
];

class GastosPantalla extends StatefulWidget {
  const GastosPantalla({super.key});

  @override
  State<GastosPantalla> createState() => _GastosPantallaState();
}

class _GastosPantallaState extends State<GastosPantalla> {


 final textDescripcion = TextEditingController();
  final textMonto = TextEditingController();
    final textFecha = TextEditingController();
    String _categoria = categorias.first;



 Future<void> guardarGasto(BuildContext context) async{
    //ingresamos nuestro primer registro
    Map<String, dynamic> nuevoGasto = {
      'descripcion' : textDescripcion.text,
      'monto' : textMonto.text,
      'categoria': _categoria,
      'fecha' : textFecha.text,
      
    };

     try {
      // Llamamos al método que acabamos de crear en el Helper
      int idReg = await DatabaseHelper.instance.insertarGasto(nuevoGasto);

      if (idReg > 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Gasto #$idReg guardada en local!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al guardar Gasto: $e'),
          backgroundColor: Colors.red,
        ),
      );
      
      textDescripcion.clear();
      textMonto.clear();
      textFecha.clear();
      categorias.clear();
       Future.delayed(const Duration(seconds: 1),(){
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => GastosPantalla(),
          )
       );
       } );

    }
 }
 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text('GASTOS'),
      ),
      body: Padding(padding: EdgeInsets.all(18),

      child: Column(
        children:[
    
         TextField(
                decoration: InputDecoration(
                  labelText: 'Descripción',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description)
                ),
              ),

              SizedBox(height: 20),

               TextField(
                decoration: InputDecoration(
                  labelText: 'Monto',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.money),
                ),
              ),

              SizedBox(height: 20),


              
               DropdownButtonFormField<String>(
              decoration: InputDecoration(
                labelText: 'Categorias',
                prefixIcon: Icon(Icons.category),
                border: OutlineInputBorder()
              ),
              items: categorias
                    .map((c) =>DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
              onChanged:(v) => setState(() =>  _categoria = v! )),

              SizedBox(height: 20),

                TextField(
              controller: textFecha,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Fecha',
                prefixIcon: Icon(Icons.calendar_month)
              ),
              onTap: () async{
                DateTime? fecha = await showDatePicker(
                  context: context, 
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2024), 
                  lastDate: DateTime(2100)
                  );
                  if (fecha != null){
                    textFecha.text=
                    "${fecha.day}/${fecha.month}/${fecha.year}";  
                  }
              },
            ),

            SizedBox(height: 20,),




                ElevatedButton(
                onPressed: () async {
                  await guardarGasto(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ), 
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center, 
                  children: [
                    Icon(Icons.save),
                    SizedBox(width: 10,),
                    Text('Guardar')
                  ],
                )




      )
      ]
      ),
      ),
   );
  }
}