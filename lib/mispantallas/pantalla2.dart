import 'package:flutter/material.dart';

/// --- PANTALLA 2: pantalla2 ---
class pantalla2 extends StatelessWidget {
  const pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8DC), // Fondo Vainilla Pastel
      appBar: AppBar(
        leading: const Icon(Icons.home_outlined, color: Colors.black),
        title: const Text("CHOOSE YOUR COFFEE", style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFFBC8F8F), // Café Rosado Pastel
        elevation: 1,
        actions: const [
          Icon(Icons.menu, color: Colors.black), 
          SizedBox(width: 10)
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.all(25),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: [
                // AQUÍ PEGA TUS URLS DE GITHUB (RAW)
                _cuadroCafe('https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/bebidas_calientes.jpg'), 
                _cuadroCafe('https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/bebidas_frias.jpg'),
                _cuadroCafe('https://raw.githubusercontent.com/navalucia/imagenes-para-flutter-6J-11-Febrero/refs/heads/main/cafe1.jpg'),
                _cuadroCafe('https://raw.githubusercontent.com/navalucia/imagenes-para-flutter-6J-11-Febrero/refs/heads/main/cafe3.jpg'),
              ],
            ),
          ),
          // SECCIÓN DE FORMULARIO (Basada en el diseño)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30), 
                topRight: Radius.circular(30)
              ),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 10, spreadRadius: 1)
              ]
            ),
            child: Column(
              children: [
                const TextField(
                  style: TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    hintText: "Tipo de grano o bebida",
                    hintStyle: TextStyle(color: Colors.black45),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF8D6E63))),
                  )
                ),
                const TextField(
                  style: TextStyle(color: Colors.black),
                  decoration: InputDecoration(
                    hintText: "Fecha y Hora de entrega",
                    hintStyle: TextStyle(color: Colors.black45),
                    enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFF8D6E63))),
                  )
                ),
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5D4037), // Café oscuro
                    padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () => Navigator.pushNamed(context, '/pantalla3'),
                  child: const Text("BOOK NOW", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  // FUNCIÓN PARA RENDERIZAR LAS IMÁGENES DEL GRID
  Widget _cuadroCafe(String url) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF8D6E63), width: 1.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.network(
          url,
          fit: BoxFit.cover,
          // Muestra un icono de café mientras carga o si hay error
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return const Center(child: CircularProgressIndicator(color: Colors.brown));
          },
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.local_cafe, color: Colors.brown, size: 40),
        ),
      ),
    );
  }
}