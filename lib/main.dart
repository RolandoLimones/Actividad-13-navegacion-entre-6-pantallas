import 'package:flutter/material.dart';
import 'pantallas/inicio.dart';
import 'pantallas/registro.dart';
import 'pantallas/sesion.dart';
import 'pantallas/bienvenido.dart';
import 'pantallas/alimentos.dart';
import 'pantallas/juguetes.dart';

void main() {
  runApp(const PetcoApp());
}

class PetcoApp extends StatelessWidget {
  const PetcoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Petco App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const InicioScreen(),
        '/registro': (context) => const RegistroScreen(),
        '/sesion': (context) => const SesionScreen(),
        '/bienvenido': (context) => const BienvenidoScreen(),
        '/alimentos': (context) => const AlimentosScreen(),
        '/juguetes': (context) => const JuguetesScreen(),
      },
    );
  }
}