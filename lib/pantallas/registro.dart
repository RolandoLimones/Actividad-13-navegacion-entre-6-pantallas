import 'package:flutter/material.dart';

class RegistroScreen extends StatelessWidget {
  const RegistroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              
              // Título
              const Text(
                'Registrarse',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),
              
              // Subtítulo
              const Text(
                'ingresa tus datos --Rolando Contreras 6I--',
                style: TextStyle(
                  fontSize: 14,
                  color: Color.fromARGB(255, 0, 0, 0),
                ),
              ),
              const SizedBox(height: 20), // Reducido de 30 a 20
              
              // Inputs verticales: Nombre, Correo, Contraseña
              _buildInputField('Nombre', isPassword: false),
              const SizedBox(height: 10), // Reducido de 15 a 10
              _buildInputField('Correo', isPassword: false),
              const SizedBox(height: 10), // Reducido de 15 a 10
              _buildInputField('Contraseña', isPassword: true),
              const SizedBox(height: 15), // Reducido de 20 a 15
              
              // Inputs horizontales: País, Estado, Ciudad
              Row(
                children: [
                  Expanded(child: _buildSmallInputField('País')),
                  const SizedBox(width: 8), // Reducido de 10 a 8
                  Expanded(child: _buildSmallInputField('Estado')),
                  const SizedBox(width: 8), // Reducido de 10 a 8
                  Expanded(child: _buildSmallInputField('Ciudad')),
                ],
              ),
              const SizedBox(height: 10), // Reducido de 15 a 10
              
              // Inputs verticales: Colonia, Calle y número
              _buildInputField('Colonia', isPassword: false),
              const SizedBox(height: 10), // Reducido de 15 a 10
              _buildInputField('Calle y número', isPassword: false),
              const SizedBox(height: 25), // Reducido de 30 a 25
              
              // Botón Listo (ahora más pequeño)
              Center(
                child: SizedBox(
                  width: 200, // Ancho fijo para hacerlo más pequeño
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2196F3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12), // Reducido de 15 a 12
                    ),
                    child: const Text(
                      'Listo',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16, // Reducido de 18 a 16
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8), // Reducido de 10 a 8
              
              // Botón Volver
              Center(
                child: SizedBox(
                  width: 180, // Reducido de 200 a 180
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF2196F3), width: 2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 10), // Reducido de 12 a 10
                    ),
                    child: const Text(
                      'Volver',
                      style: TextStyle(
                        color: Color(0xFF2196F3),
                        fontSize: 14, // Reducido de 16 a 14
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25), // Reducido de 30 a 25
              
              // Imagen pequeña centrada
              Container(
                width: 120,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://raw.githubusercontent.com/RolandoLimones/misimagenesPetco/refs/heads/main/minipetco.png', 
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para inputs grandes (ahora más compactos)
  Widget _buildInputField(String hintText, {required bool isPassword}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color(0xFF2196F3),
          width: 2,
        ),
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: hintText,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12), // Reducido vertical de 15 a 12
          border: InputBorder.none,
          isDense: true, // Hace el input más compacto
        ),
      ),
    );
  }

  // Widget para inputs pequeños (ahora más compactos)
  Widget _buildSmallInputField(String hintText) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        border: Border.all(
          color: const Color(0xFF2196F3),
          width: 2,
        ),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hintText,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), // Reducido padding
          border: InputBorder.none,
          isDense: true, // Hace el input más compacto
        ),
      ),
    );
  }
}