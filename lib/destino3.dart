import 'package:flutter/material.dart';
import 'package:cafeteria_jacm/menu.dart';

class Destino3 extends StatefulWidget {
  const Destino3({super.key});

  @override
  State<Destino3> createState() => _Destino3State();
}

class _Destino3State extends State<Destino3> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Destino 3"),
      ),
      drawer: menuDrawer(context),
      body: Container(),
    );
  }
}