import 'package:flutter/material.dart';

class AlimentosScreen extends StatelessWidget {
  const AlimentosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color pastelRed = const Color.fromARGB(255, 255, 128, 128);
    final Color darkBlue = const Color(0xFF0D47A1);
    final Color azulBotones = const Color(0xFF2196F3); // Mismo azul de los botones

    return Scaffold(
      appBar: AppBar(
        backgroundColor: pastelRed,
        elevation: 0,
        leading: Icon(Icons.local_offer, color: azulBotones), // Cambiado a azul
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
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 5),
            child: Column(
              children: [
                Text(
                  "ALIMENTOS",
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                Text(
                  "En esta sección puedes ver y comprar alimentos de mascota a domicilio --Rolando Contreras 6I--",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.black),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCategoryButton("Comida", true, darkBlue, () {}),
                _buildCategoryButton("Juguetes", false, darkBlue, () {
                  Navigator.pushNamed(context, '/juguetes');
                }),
                _buildCategoryButton("Ropa", false, darkBlue, () {}),
              ],
            ),
          ),

          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(15),
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              childAspectRatio: 0.8,
              children: [
                // Primer producto - Sin navegación
                _buildProductItem(
                  "Croquetas 500gr",
                  "300",
                  "https://raw.githubusercontent.com/RolandoLimones/imagenes_act10/refs/heads/main/croquetas.png",
                ),

                _buildProductItem(
                  "Lata de pollo",
                  "150",
                  "https://raw.githubusercontent.com/RolandoLimones/imagenes_act10/refs/heads/main/pollito.jpg",
                ),

                _buildProductItem(
                  "Comida de tortuga",
                  "80",
                  "https://raw.githubusercontent.com/RolandoLimones/imagenes_act10/refs/heads/main/tortuga.jpg",
                ),

                _buildProductItem(
                  "Comida para gato",
                  "300",
                  "https://raw.githubusercontent.com/RolandoLimones/imagenes_act10/refs/heads/main/gatitos.jpg",
                ),
              ],
            ),
          ),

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
                      'https://raw.githubusercontent.com/RolandoLimones/imagenes_Act9_Flutter/refs/heads/main/icono.png',
                      Icons.pets),
                ),
                // Segundo ícono - lleva a inicio.dart
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                  },
                  child: _buildBottomImage(
                      'https://raw.githubusercontent.com/RolandoLimones/imagenes_Act9_Flutter/refs/heads/main/avatar.png',
                      Icons.person),
                ),
                // Tercer ícono - sin función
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

  Widget _buildCategoryButton(
      String label, bool isOutline, Color color, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: isOutline ? Colors.white : color,
        foregroundColor: isOutline ? color : Colors.white,
        side: BorderSide(color: color),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      ),
      child: Text(label),
    );
  }

  Widget _buildProductItem(String nombre, String precio, String url) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.black,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              color: Colors.grey[200],
              child: Image.network(
                url,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              width: double.infinity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    nombre,
                    style: const TextStyle(
                      fontSize: 16, 
                      fontWeight: FontWeight.bold
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "\$$precio",
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.orange,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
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