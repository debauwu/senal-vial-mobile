import 'package:flutter/material.dart';
import '../../data/firebase_service.dart';
import '../../data/models.dart';
import '../qr_scanner/qr_scanner_screen.dart';
import 'create_senaletica_screen.dart';
import 'detail_senaletica_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = FirebaseService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Señaléticas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            tooltip: 'Escanear QR',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QrScannerScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
            onPressed: () async {
              await service.signOut();
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateSenaleticaScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Nueva señal'),
      ),
      body: StreamBuilder<List<Senaletica>>(
        stream: service.getSenaleticas(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(
              child: Text('Error al cargar señaléticas. Revisa tu conexión.'),
            );
          }
          final items = snapshot.data ?? [];
          if (items.isEmpty) {
            return const Center(
              child: Text('No hay señaléticas registradas aún.'),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 88),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];
              Color badgeColor = Colors.green;
              if (item.estadoActual == 'Regular') badgeColor = Colors.orange;
              if (item.estadoActual == 'Malo') badgeColor = Colors.red;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: badgeColor,
                    child: const Icon(Icons.signpost, color: Colors.white),
                  ),
                  title: Text('${item.id} - ${item.nombre}'),
                  subtitle: Text('${item.ubicacionTexto}\nEstado: ${item.estadoActual}'),
                  isThreeLine: true,
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailSenaleticaScreen(senaletica: item),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}