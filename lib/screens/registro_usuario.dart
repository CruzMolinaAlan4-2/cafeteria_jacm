import 'package:flutter/material.dart';

class RegistroUsuario extends StatefulWidget {
  const RegistroUsuario({super.key});

  @override
  State<RegistroUsuario> createState() => _RegistroUsuarioState();
}

class _RegistroUsuarioState extends State<RegistroUsuario> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _acceptTerms = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Formulario Registro de Usuarios"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/images/user.JPG', height: 90,),
                SizedBox(height: 20,),
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Nombre',
                    hintText: 'Ingresar su nombre',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresar su nombre';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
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
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Telefono',
                    hintText: 'Ingresar su telefono',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor ingresar su telefono';
                    }
                    if(!RegExp(r'^[0-9]+$').hasMatch(value)){
                      return "Ingrese su número de telefono valido";
                    }
                    if(value.length != 10){
                      return 'El número de telefono debe ser de 10 dígitos';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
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
                  }
                ),
                SizedBox(height: 20),
                
                // Checkbox para aceptar términos y condiciones
                Row(
                  children: [
                    Checkbox(
                      value: _acceptTerms, 
                      onChanged: (bool? value) {
                        setState(() {
                          _acceptTerms = value ?? false;
                        });
                      },
                    ),
                    Text('Acepto los terminos y condiciones'),
                  ],
                ),
                
                if(!_acceptTerms)
                  Text(
                    'Debes aceptar los terminos y condiciones', 
                    style: TextStyle(color: Colors.red),
                  ),

                SizedBox(height: 20),

                ElevatedButton(onPressed: () {
                  // Validación del formulario
                    if (_formKey.currentState!.validate() && _acceptTerms) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Formulario valido enviado"),
                        ));
                    } else if (!_acceptTerms) {
                      setState(() {
                      });
                    }
                  },
                  child: Text("Enviar"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}