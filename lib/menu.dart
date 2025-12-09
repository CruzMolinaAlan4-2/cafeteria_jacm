import 'package:flutter/material.dart';
import 'package:cafeteria_jacm/destino1.dart';
import 'package:cafeteria_jacm/destino2.dart';
import 'package:cafeteria_jacm/destinos.dart';


Widget menuDrawer(BuildContext context){
  return Drawer(
    child: ListView(
          children: [
            ListTile(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Destinos()));
              },
              title: Text("Destinos"),
            ),
            ListTile(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Destino1()));
              },
              title: Text("Cotizaciones"),
            ),
            ListTile(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Destino2()));
              },
              title: Text("Acerca de..."),
            ),
          ],
        ),
  );
}