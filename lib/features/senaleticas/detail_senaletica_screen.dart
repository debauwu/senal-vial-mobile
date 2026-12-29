import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import '../../data/firebase_service.dart';
import '../../data/models.dart';
import '../inspecciones/create_inspeccion_screen.dart';

class DetailSenaleticaScreen extends StatefulWidget {
  final Senaletica senaletica;

  const DetailSenaleticaScreen({super.key, required this.senaletica});

  @override
  State<DetailSenaleticaScreen> createState() => _DetailSenaleticaScreenState();
}

class _DetailSenaleticaScreenState extends State<DetailSenaleticaScreen> {
  final _qrKey = GlobalKey();
  final _service = FirebaseService();
  bool _sharing = false;

  Future<void> _compartirQr() async {
    setState(() {
      _sharing = true;
    });
    try {
      final boundary =
          _qrKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final bytes = byteData.buffer.asUint8List();
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/qr_${widget.senaletica.id}.png');
      await file.writeAsBytes(bytes);
      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'QR de señalética ${widget.senaletica.id}',
      );
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo exportar el código QR.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _sharing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.senaletica;
    return Scaffold(
      appBar: AppBar(title: Text('Ficha ${s.id}')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CreateInspeccionScreen(senaletica: s),
            ),
          );
        },
        icon: const Icon(Icons.add_a_photo),
        label: const Text('Inspeccionar'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.nombre,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Código: ${s.id}'),
                    Text('Ubicación: ${s.ubicacionTexto}'),
                    Text('Descripción: ${s.descripcion}'),
                    Text('Estado actual: ${s.estadoActual}'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Column(
                children: [
                  RepaintBoundary(
                    key: _qrKey,
                    child: Container(
                      color: Colors.white,
                      padding: const EdgeInsets.all(12),
                      child: QrImageView(
                        data: s.codigoQR,
                        size: 180,
                        backgroundColor: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: _sharing ? null : _compartirQr,
                    icon: const Icon(Icons.download),
                    label: Text(_sharing ? 'Generando...' : 'Descargar / Compartir QR'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Historial de inspecciones',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            StreamBuilder<List<Inspeccion>>(
              stream: _service.getInspecciones(s.id),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return const Text('Error al cargar historial.');
                }
                final list = snapshot.data ?? [];
                if (list.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.only(bottom: 80),
                    child: Text('Aún no hay inspecciones para esta señalética.'),
                  );
                }
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.only(bottom: 80),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final insp = list[index];
                    final fecha =
                        '${insp.fechaHora.day}/${insp.fechaHora.month}/${insp.fechaHora.year} '
                        '${insp.fechaHora.hour.toString().padLeft(2, '0')}:'
                        '${insp.fechaHora.minute.toString().padLeft(2, '0')}';
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Estado: ${insp.estadoConservacion} - $fecha',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Técnico: ${insp.tecnicoEmail}'),
                            Text('Observación: ${insp.observacion}'),
                            if (insp.recomendacion.isNotEmpty)
                              Text('Recomendación: ${insp.recomendacion}'),
                            if (insp.fotoUrl.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Image.network(
                                insp.fotoUrl,
                                height: 180,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const Text('No se pudo cargar la foto.'),
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}