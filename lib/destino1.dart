import 'package:flutter/material.dart';
import 'package:cafeteria_jacm/menu.dart';

class Destino1 extends StatefulWidget {
  const Destino1({super.key});

  @override
  State<Destino1> createState() => _Destino1State();
}

class _Destino1State extends State<Destino1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Destino 1"),
      ),
      drawer: menuDrawer(context),
      body: Container(),
    );
  }
}