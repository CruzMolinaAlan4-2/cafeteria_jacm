import 'package:flutter/material.dart';
import 'package:cafeteria_jacm/menu.dart';

class Destino2 extends StatefulWidget {
  const Destino2({super.key});

  @override
  State<Destino2> createState() => _Destino2State();
}

class _Destino2State extends State<Destino2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Destino 2"),
      ),
      drawer: menuDrawer(context),
      body: Container(),
    );
  }
}