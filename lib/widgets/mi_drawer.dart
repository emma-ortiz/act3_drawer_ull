import 'package:flutter/material.dart';

class MiDrawer extends StatelessWidget {
  const MiDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // ENCABEZADO
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.lightGreen.shade100,
              image: const DecorationImage(
                image: NetworkImage('https://raw.githubusercontent.com/emma-ortiz/imagenes-flutter/refs/heads/main/olivos.jpg'),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(Colors.black45, BlendMode.darken), // Oscurece la imagen para que el texto resalte
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Olivos Verdes',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 1.2),
                ),
                SizedBox(height: 4),
                Text('📍 Av. Las Fresas #450, Col. Centro', style: TextStyle(color: Colors.white70, fontSize: 12)),
                Text('📞 +52 555 123 4567', style: TextStyle(color: Colors.white70, fontSize: 12)),
                Text('✉️ contacto@olivosverdes.com', style: TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),

          // OPCIÓN 1: MENÚ VIRTUAL
          ListTile(
            leading: Icon(Icons.restaurant_menu, color: Theme.of(context).colorScheme.secondary),
            title: const Text('Menú Virtual', style: TextStyle(fontSize: 16)),
            onTap: () {
              Navigator.pop(context); // Cierra el drawer
              Navigator.pushNamed(context, '/menu');
            },
          ),

          // OPCIÓN 2: CARRITO
          ListTile(
            leading: Icon(Icons.shopping_basket, color: Theme.of(context).colorScheme.secondary),
            title: const Text('Carrito de Compras', style: TextStyle(fontSize: 16)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/carrito');
            },
          ),

          // OPCIÓN 3: CATEGORÍAS (Desplegable)
          ExpansionTile(
            leading: Icon(Icons.category, color: Theme.of(context).colorScheme.secondary),
            title: const Text('Categorías', style: TextStyle(fontSize: 16)),
            childrenPadding: const EdgeInsets.only(left: 40), // Sangría para sub-opciones
            children: [
              ListTile(
                leading: Icon(Icons.brightness_7, size: 20, color: Colors.orange.shade400),
                title: const Text('Cítricas'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/categorias/citricas');
                },
              ),
              ListTile(
                leading: Icon(Icons.spa, size: 20, color: Colors.brown.shade400),
                title: const Text('Neutras'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/categorias/neutras');
                },
              ),
              ListTile(
                leading: Icon(Icons.cake, size: 20, color: Colors.pink.shade300),
                title: const Text('Dulces'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/categorias/dulces');
                },
              ),
            ],
          ),

          // OPCIÓN 4: PERFIL
          ListTile(
            leading: Icon(Icons.person, color: Theme.of(context).colorScheme.secondary),
            title: const Text('Mi Perfil', style: TextStyle(fontSize: 16)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/perfil');
            },
          ),

          // OPCIÓN 5: RASTREO DE PEDIDO
          ListTile(
            leading: Icon(Icons.local_shipping, color: Theme.of(context).colorScheme.secondary),
            title: const Text('Rastreo de Pedido', style: TextStyle(fontSize: 16)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/rastreo');
            },
          ),
        ],
      ),
    );
  }
}