import 'package:flutter/material.dart';
import '../widgets/mi_drawer.dart';

class CategoriasPage extends StatelessWidget {
  final String titulo;
  final String imagenUrl;

  const CategoriasPage({super.key, required this.titulo, required this.imagenUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Categoría: $titulo')),
      drawer: const MiDrawer(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Frutas $titulo', style: const TextStyle(fontSize: 22, color: Colors.black54)),
            const SizedBox(height: 20),
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                imagenUrl,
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