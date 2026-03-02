import 'package:flutter/material.dart';
import 'package:myapp/mispantallas/inicio.dart';
import 'package:myapp/mispantallas/pantalla2.dart';
import 'package:myapp/mispantallas/pantalla3.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Cafetería Fernanda',
    // Rutas nombradas actualizadas
    initialRoute: '/',
    routes: {
      '/': (context) => const inicio(),
      '/pantalla2': (context) => const pantalla2(),
      '/pantalla3': (context) => const pantalla3(),
    },
  ));
}
