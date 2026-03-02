import 'package:flutter/material.dart';


class inicio extends StatelessWidget {
  const inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF5E6), // Crema Pastel
      appBar: AppBar(
        leading: const Icon(Icons.home_outlined, color: Colors.black),
        title: const Text("COFFEE SHOP", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFFD2B48C), // Canela Pastel
        elevation: 1,
        actions: const [
          Icon(Icons.search, color: Colors.black), 
          SizedBox(width: 10),
          Icon(Icons.menu, color: Colors.black),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          const Text("Fernanda Lucia Aguirre Nava", 
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.black)),
          const Text("Grupo: 6J", style: TextStyle(color: Color(0xFF6D4C41), fontSize: 16)),
          const Spacer(),
          // Imagen desde GitHub Raw
          Center(
            child: Image.network(
              'https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/bebidas_calientes.jpg',
              height: 320,
              errorBuilder: (context, error, stackTrace) => 
                const Icon(Icons.coffee_rounded, size: 150, color: Color(0xFF8D6E63)),
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(bottom: 60),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6F4E37), // Café Grano
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: const StadiumBorder(),
              ),
              onPressed: () => Navigator.pushNamed(context, '/pantalla2'),
              child: const Text("EXPLORE", style: TextStyle(letterSpacing: 2)),
            ),
          ),
        ],
      ),
    );
  }
}