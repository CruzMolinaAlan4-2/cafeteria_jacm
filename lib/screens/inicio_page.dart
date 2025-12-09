import 'package:flutter/material.dart';
import 'package:cafeteria_jacm/screens/registro_usuario.dart';

class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inicio')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Image.asset('assets/images/global.png', height: 90,),
                SizedBox(height: 20,),
                Text(
                  'Iniciar Sesión',
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Utiliza tu correo y contraseña para continuar',
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: 14),
                ),

                // Autenticacion con email y password
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    hintText: 'Ingresar su email',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresar su email';
                    }
                    if(!RegExp(r'^*[W+\_]+@([W-]+\_)+[W-[{2,4}]$').hasMatch(value)){
                      return 'Ingrese un correo electrónico válido';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 28),

                // Autenticador con password
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Contraseña',
                    hintText: 'Ingresar su contraseña',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresar su contraseña';
                    }
                    // Validar que sea la longitud no menor de 8 digitos
                    if(value.length < 8) {
                      return 'Ingrese una contraseña válida';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Formulario valido enviado")),
                      );
                    } else {
                      setState(() {});
                    }
                  },
                  child: Text("Iniciar Sesion"),
                ),

                GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => RegistroUsuario()));
                  },
                  child: Text(
                    'No tienes cuenta? Registrate',
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}