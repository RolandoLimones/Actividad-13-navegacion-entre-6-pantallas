import 'package:flutter/material.dart';

class BienvenidoScreen extends StatelessWidget {
  const BienvenidoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color pastelRed = const Color.fromARGB(255, 255, 128, 128);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: pastelRed,
        elevation: 0,
        leading: GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/alimentos');
          },
          child: const Icon(Icons.local_offer, color: Colors.white),
        ),
        title: const Icon(Icons.pets, color: Colors.white),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.vaccines, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          // Espacio inicial
          const SizedBox(height: 40),
          
          // Título principal (centrado)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              "¡Bienvenido a Petco App!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          
          // Espacio entre título y primer párrafo
          const SizedBox(height: 30),
          
          // Primer párrafo (justificado)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.0),
            child: Text(
              "Aqui puedes comprar productos para mascota a domicilio y ver animales que puedes comprar en sucursales cercanas a ti",
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
                height: 1.5,
              ),
            ),
          ),
          
          // Espacio entre párrafos
          const SizedBox(height: 30),
          
          // Segundo párrafo (justificado)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.0),
            child: Text(
              "¡Usa la barra de navegación superior para ver productos, animales y medicamentos! --Rolando Contreras Limones 6I--",
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
                height: 1.5,
              ),
            ),
          ),
          
          // Espacio flexible para empujar la barra inferior hacia abajo
          const Expanded(
            child: SizedBox(),
          ),
          
          // Barra de navegación inferior
          Container(
            color: pastelRed,
            height: 70,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Primer ícono - lleva a bienvenido.dart
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(context, '/bienvenido', (route) => false);
                  },
                  child: _buildBottomImage(
                    'https://raw.githubusercontent.com/RolandoLimones/misimagenesPetco/refs/heads/main/iconousado.png',
                    Icons.pets),
                ),
                // Segundo ícono - lleva a inicio.dart (AVATAR)
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                  },
                  child: _buildBottomImage(
                    'https://raw.githubusercontent.com/RolandoLimones/imagenes_Act9_Flutter/refs/heads/main/avatar.png',
                    Icons.person),
                ),
                // Tercer ícono - sin función por ahora
                _buildBottomImage(
                  'https://raw.githubusercontent.com/RolandoLimones/imagenes_Act9_Flutter/refs/heads/main/carrito.png',
                  Icons.shopping_cart),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomImage(String url, IconData fallback) {
    return SizedBox(
      width: 50,
      height: 50,
      child: Image.network(
        url,
        errorBuilder: (context, error, stackTrace) =>
            Icon(fallback, color: Colors.white),
      ),
    );
  }
}