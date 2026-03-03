import 'package:flutter/material.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Espacio para imagen con tamaño controlado manualmente
              Container(
                height: 250, // Altura fija que puedes ajustar manualmente
                width: double.infinity, // Ancho completo
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.network(
                    'https://raw.githubusercontent.com/RolandoLimones/misimagenesPetco/refs/heads/main/petco.png',
                    fit: BoxFit.contain, // Mantiene proporciones sin cortar
                    width: double.infinity,
                    height: 250, // Misma altura que el contenedor
                  ),
                ),
              ),
              const SizedBox(height: 30),
              
              // Título Petco
              const Text(
                'Petco',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2196F3),
                ),
              ),
              const SizedBox(height: 10),
              
              // Texto descriptivo
              const Text(
                'En esta app puedes comprar productos de mascota a domicilio --Rolando Contreras 6I--',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Color.fromARGB(255, 0, 0, 0),
                ),
              ),
              const SizedBox(height: 40),
              
              // Botón Registrarse
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/registro');
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF2196F3), width: 2),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'Registrarse',
                    style: TextStyle(
                      color: Color(0xFF2196F3),
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              
              // Botón Iniciar sesión
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/sesion');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2196F3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                  ),
                  child: const Text(
                    'Iniciar sesión',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Texto Admin con línea
              GestureDetector(
                onTap: () {
                  // Aquí puedes agregar la navegación para admin si es necesario
                },
                child: Column(
                  children: [
                    const Text(
                      'Admin',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF2196F3),
                      ),
                    ),
                    Container(
                      height: 2,
                      width: 50,
                      color: const Color(0xFF2196F3),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}