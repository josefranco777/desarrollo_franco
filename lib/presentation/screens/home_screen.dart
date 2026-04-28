import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/screens/mision_screen.dart';
import 'package:flutter_application_1/presentation/screens/login_screen.dart';
import 'package:flutter_application_1/presentation/screens/perfil_screen.dart';
import 'package:flutter_application_1/presentation/screens/contacto_screen.dart';
import 'package:flutter_application_1/presentation/screens/ajustes_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int counter = 0;

  void increaseBy(int value) {
    setState(() {
      counter += value;
    });
  }

  void reset() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CounterApp'),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              child: Image.asset('assets/images/logo.png'),
            ),

            // ── Home ──
            ListTile(
              title: const Text('Home'),
              subtitle: const Text('Pagina principal'),
              leading: const Icon(Icons.home),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(),

            // ── Mision ──
            ListTile(
              title: const Text('Mision'),
              subtitle: const Text('Encuentra nuestra mision'),
              leading: const Icon(Icons.military_tech),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MisionScreen(),
                  ),
                );
              },
            ),
            const Divider(),

            // ── Login ──
            ListTile(
              title: const Text('Login'),
              subtitle: const Text('Inicia sesion'),
              leading: const Icon(Icons.lock),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginScreen(),
                  ),
                );
              },
            ),
            const Divider(),

            // ── Perfil ──
            ListTile(
              title: const Text('Perfil'),
              subtitle: const Text('Ver mi perfil'),
              leading: const Icon(Icons.person),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PerfilScreen(),
                  ),
                );
              },
            ),
            const Divider(),

            // ── Contacto ──
            ListTile(
              title: const Text('Contacto'),
              subtitle: const Text('Comunicate con nosotros'),
              leading: const Icon(Icons.contact_mail),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContactoScreen(),
                  ),
                );
              },
            ),
            const Divider(),

            // ── Ajustes ──
            ListTile(
              title: const Text('Ajustes'),
              subtitle: const Text('Configuracion de la app'),
              leading: const Icon(Icons.settings),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AjustesScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$counter',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Clicks',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'reset',
            onPressed: reset,
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'increase',
            onPressed: () => increaseBy(1),
            child: const Text('+1'),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'decrease',
            onPressed: () => increaseBy(-1),
            child: const Text('-1'),
          ),
        ],
      ),
    );
  }
}