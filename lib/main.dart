import 'package:flutter/material.dart';
import 'laspaginas/menu_page.dart';
import 'laspaginas/carrito_page.dart';
import 'laspaginas/categorias_page.dart';
import 'laspaginas/perfil_page.dart';
import 'laspaginas/rastreo_page.dart';

void main() {
  runApp(const OlivosVerdesApp());
}

class OlivosVerdesApp extends StatelessWidget {
  const OlivosVerdesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Olivos Verdes',
      theme: ThemeData(
        // Verdes claros y rosas fuertes
        primaryColor: Colors.lightGreen.shade300,
        scaffoldBackgroundColor: Colors.grey.shade50,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.lightGreen.shade400,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        iconTheme: IconThemeData(color: Colors.pink.shade600),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: Colors.lightGreen.shade400,
          secondary: Colors.pink.shade600, // Rosa fuerte para acentos
        ),
      ),
      initialRoute: '/menu',
      routes: {
        '/menu': (context) => const MenuPage(),
        '/carrito': (context) => const CarritoPage(),
        '/categorias/citricas': (context) => const CategoriasPage(titulo: 'Cítricas', imagenUrl: 'https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/naranja.jpg'),
        '/categorias/neutras': (context) => const CategoriasPage(titulo: 'Neutras', imagenUrl: 'https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/coco.jpg'),
        '/categorias/dulces': (context) => const CategoriasPage(titulo: 'Dulces', imagenUrl: 'https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/calabaza.jpg'),
        '/perfil': (context) => const PerfilPage(),
        '/rastreo': (context) => const RastreoPage(),
      },
    );
  }
}