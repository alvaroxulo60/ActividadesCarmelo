/*
[] TODO: Añadir funcionalidad al botón.
[] TODO: Mi código es legible y está bien comentando.
 */

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Home extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _HomeState();
  }
}

class _HomeState extends State<Home> {
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Image.asset("assets/images/logo.png", width: 250, height: 250),
            SizedBox(height: 50,),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: .center,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 50, right: 50),
                    child: TextFormField(
                      keyboardType: .name,
                      decoration: InputDecoration(label: Text("First Name")),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Este campo debe estar relleno";
                        }
                        if (value.length < 3 || value.length > 10) {
                          return "El texto debe tener entre 3 y 10 caracteres";
                        } else {
                          return null;
                        }
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: 50, right: 50),
                    child: TextFormField(
                      keyboardType: .name,
                      decoration: InputDecoration(label: Text("Last Name")),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Este campo debe estar relleno";
                        }
                        if (value.length < 3 || value.length > 10) {
                          return "El texto debe tener entre 3 y 10 caracteres";
                        } else {
                          return null;
                        }
                      },
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: 50, right: 50),
                    child: TextFormField(
                      keyboardType: .number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(label: Text("Age")),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Este campo debe estar relleno";
                        }
                        final number = int.parse(value);
                        if (number < 18 || number > 100) {
                          return "La edad debe ser entre 18 y 100";
                        } else {
                          return null;
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.gamepad, color: Colors.blue),
              onPressed: () {
                if(_formKey.currentState!.validate()){
                  Navigator.pushNamed(context, "/terms");
                }
              },
              label: Text(
                "Go!!",
                style: TextStyle(color: Colors.black, fontWeight: .bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromRGBO(239, 56, 103, 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
