

import 'package:flutter/material.dart';
import 'package:flutter_application_1/widget/pagina2.dart';

class pagina1 extends StatefulWidget {
  const pagina1({super.key});

  @override
  State<StatefulWidget> createState(){
    return Disenio();
  }
}

class Disenio extends State<pagina1> {

  final _llave= GlobalKey<FormState>();
  TextEditingController nombre = TextEditingController();
  TextEditingController apellidos = TextEditingController();
  

  String? _valNombre(String? value){
    if(value == null || value.isEmpty){
      return "El nombre no puede estar vacío";
    }
    final exp = RegExp(r'^[a-zA-Z]+$');
    if(!exp.hasMatch(value)){
      return "El nombre debe contener caracteres";
    }
    String letra = value[0];
    if(letra.toUpperCase() != letra){
      return "El nombre debe contener solo letras mayúsculas";
    }
    String resto = value.substring(1);
    if(resto.toLowerCase() != resto){
      return "El nombre debe contener solo letras minusculas";
    }
    
    return null;
  }

  String? _valApellidos(String? value){
    if(value == null || value.isEmpty){
      return "El nombre no puede estar vacío";
    }
    final exp = RegExp(r'^[a-zA-Z]+$');
    if(!exp.hasMatch(value)){
      return "El nombre debe contener caracteres";
    }
    String letra = value[0];
    if(letra.toUpperCase() != letra){
      return "El nombre debe contener solo letras mayúsculas";
    }
    String resto = value.substring(1);
    if(resto.toLowerCase() != resto){
      return "El nombre debe contener solo letras minusculas";
    }
    
    return null;
  }

  void validar(){
    String nom = nombre.text;
    String apel = apellidos.text;
    String cadena = nom + " - " + apel;
    if(_llave.currentState?.validate() ?? false){
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Pagina2(cadena: cadena)),
      );
    }else{
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("El formulario no es válido"),
        backgroundColor: Colors.red,
      ));
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Practica 1"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),

      body: Form(
        key: _llave,
        child: Column(
          children: [

            Expanded(
              flex: 3,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 15,
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      
                      TextFormField(
                        controller:nombre,
                        decoration: const InputDecoration(
                          labelText: "Nombre",
                        ),
                        validator: _valNombre,
                      ),
        
                      TextFormField(
                        controller:apellidos,
                        decoration: const InputDecoration(
                          labelText: "Apellidos",
                        ),
                        validator: _valApellidos,
                      ),
              
                    ]
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: validar,
                    child: Text("Aceptar"),
                  ),
                ),
              ),
            ),
          ],

        ),
      ),
    );
  }
}