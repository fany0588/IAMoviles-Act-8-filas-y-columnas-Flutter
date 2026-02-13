import 'package:flutter/material.dart';

void main() => runApp(const AppAmazon());

class AppAmazon extends StatelessWidget {
  const AppAmazon({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Amazon Estefania',
      home: PantallaAmazon(),
      debugShowCheckedModeBanner: false,
    );
  }
}// fin clase AppAmazon


class PantallaAmazon extends StatelessWidget {
  const PantallaAmazon({super.key});

  // Colores solicitados
  final Color moka = const Color.fromARGB(255, 48, 87, 110);
  final Color topo = const Color.fromARGB(255, 88, 114, 131);
  final Color cognac = const Color.fromARGB(255, 79, 115, 162);
  final Color chocolate = const Color.fromARGB(255, 127, 170, 196);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Amazon Estefania",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: moka,
        actions: const [
          Icon(Icons.electrical_services, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.home, color: Colors.white),
          SizedBox(width: 15),
        ],
      ),
      body: Column(
        children: [
          // Fila 1
          Expanded(
            child: Row(
              children: [
                _crearCaja("Celulares", Icons.phone_android, moka),
                _crearCaja("Laptops", Icons.laptop, topo),
              ],
            ),
          ),

          // Fila 2
          Expanded(
            child: Row(
              children: [
                _crearCaja("Cocina", Icons.kitchen, cognac),
                _crearCaja("Limpieza", Icons.cleaning_services, chocolate),
              ],
            ),
          ),

          // Fila 3
          Expanded(
            child: Row(
              children: [
                _crearCaja("Audio", Icons.headset, moka),
                _crearCaja("TV", Icons.tv, cognac),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _crearCaja(String texto, IconData icono, Color colorFondo) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: colorFondo,
          borderRadius: BorderRadius.circular(20.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono, size: 50, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              texto,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
