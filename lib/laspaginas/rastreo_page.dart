import 'package:flutter/material.dart';
import '../widgets/mi_drawer.dart';

class RastreoPage extends StatelessWidget {
  const RastreoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rastreo de Pedido')),
      drawer: const MiDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Tu pedido va en camino', style: TextStyle(fontSize: 22, color: Colors.black54)),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                'https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/rastreoo.jpg',
                width: 200,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }
}