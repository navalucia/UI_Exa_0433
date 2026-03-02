import 'package:flutter/material.dart';

// --- PANTALLA 3: pantalla3 ---
class pantalla3 extends StatelessWidget {
  const pantalla3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5DC), // Beige
      appBar: AppBar(
        leading: const Icon(Icons.home_outlined, color: Colors.black),
        title: const Text("ENJOY YOUR STAY!", style: TextStyle(color: Colors.black, fontSize: 16)),
        centerTitle: true,
        backgroundColor: const Color(0xFFE6CCB2), // Café Latte suave
        elevation: 1,
        actions: const [Icon(Icons.menu, color: Colors.black), SizedBox(width: 10)],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Image.network(
                'https://raw.githubusercontent.com/navalucia/imagenes_cafetria/refs/heads/main/bebidas_frias.jpg',
                height: 250,
                errorBuilder: (context, error, stackTrace) => 
                  const Icon(Icons.emoji_food_beverage_rounded, size: 120, color: Color(0xFF3E2723)),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 50),
            decoration: const BoxDecoration(
              color: Color(0xFF3E2723), // Café oscuro inferior
              borderRadius: BorderRadius.only(topLeft: Radius.circular(40), topRight: Radius.circular(40)),
            ),
            child: Column(
              children: [
                const Text("RATE US", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 2)),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) => const Icon(Icons.star, color: Color(0xFFFFD700), size: 35)),
                ),
                const SizedBox(height: 35),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEDE0D4), // Crema claro
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 15),
                    shape: const StadiumBorder(),
                  ),
                  onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')),
                  child: const Text("SUBMIT", style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}