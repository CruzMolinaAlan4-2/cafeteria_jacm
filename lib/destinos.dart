
import 'package:flutter/material.dart';
import 'package:cafeteria_jacm/menu.dart';
import 'package:cafeteria_jacm/modelos/destinosModel.dart';
import 'package:cafeteria_jacm/servicios/apiservice.dart';


class Destinos extends StatefulWidget {
  const Destinos({super.key});

  @override
  State<Destinos> createState() => _DestinosState();
}

class _DestinosState extends State<Destinos> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Theme.of(context).colorScheme.inversePrimary, title: Text("Destinos")),
      drawer: menuDrawer(context),
      body: FutureBuilder(
        future: Future.wait([obtenerDestinos()]),
        builder: (context, AsyncSnapshot<List> snapshot) {
          // 🌀 Mientras se carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(), // <-- animación de carga
                  SizedBox(height: 16),
                  Text('Cargando datos...'),
                ],
              ),
            );
          }

          // ⚠️ Si hubo error
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)),
            );
          }

          // ✅ Si tiene datos
          DestinosResponse destinos = snapshot.data![0];

          return GridView.count(
            crossAxisCount: 2,
            childAspectRatio: 0.80,
            children: [
              Container(
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Color(0xff777777), // color del borde
                    width: 1, // grosor
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5), // ← radio del redondeo
                      child: Image.asset('images/no_image.jpg', fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "Nombre de un destino muy largo",
                        maxLines: 3,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Color(0xff777777), // color del borde
                    width: 1, // grosor
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5), // ← radio del redondeo
                      child: Image.asset('images/no_image.jpg', fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "Nombre de un destino muy largo",
                        maxLines: 3,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Color(0xff777777), // color del borde
                    width: 1, // grosor
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5), // ← radio del redondeo
                      child: Image.asset('images/no_image.jpg', fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "Nombre de un destino muy largo",
                        maxLines: 3,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Color(0xff777777), // color del borde
                    width: 1, // grosor
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5), // ← radio del redondeo
                      child: Image.asset('images/no_image.jpg', fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "Nombre de un destino muy largo",
                        maxLines: 3,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Color(0xff777777), // color del borde
                    width: 1, // grosor
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5), // ← radio del redondeo
                      child: Image.asset('images/no_image.jpg', fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "Nombre de un destino muy largo",
                        maxLines: 3,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                margin: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Color(0xff777777), // color del borde
                    width: 1, // grosor
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(5), // ← radio del redondeo
                      child: Image.asset('images/no_image.jpg', fit: BoxFit.cover),
                    ),
                    Padding(
                      padding: EdgeInsets.all(5),
                      child: Text(
                        "Nombre de un destino muy largo",
                        maxLines: 3,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<DestinosResponse> obtenerDestinos() async {
    final api = ApiService();

    try {
      dynamic data = await api.get('destinos');
      return DestinosResponse.fromJson(data);
    } on ApiException catch (e) {
      print('⚠️ Error API (${e.statusCode}): ${e.message}');
      return DestinosResponse(success: false, code: e.statusCode, message: 'Error, no fue posible establecer conexión con el servidor:  ${e.message}', data: []);
    } catch (e, stacktrace) {
      print('🧨 ERROR DESCONOCIDO');
      print('Tipo: ${e.runtimeType}');
      print('Mensaje: $e');
      print('Stacktrace:\n$stacktrace');
      print('=============================');

      return DestinosResponse(success: false, code: 500, message: 'Error interno: ${e.toString()}', data: []);
    }
  }
}
