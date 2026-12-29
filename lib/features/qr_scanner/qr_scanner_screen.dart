import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../data/firebase_service.dart';
import '../senaleticas/detail_senaletica_screen.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  final _service = FirebaseService();
  bool _processing = false;

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_processing) return;
    final barcodes = capture.barcodes;
    if (barcodes.isEmpty) return;
    final raw = barcodes.first.rawValue;
    if (raw == null || raw.trim().isEmpty) return;

    setState(() {
      _processing = true;
    });

    try {
      final encontrada = await _service.getSenaleticaPorId(raw);
      if (!mounted) return;
      if (encontrada != null) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => DetailSenaleticaScreen(senaletica: encontrada),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('El código QR no corresponde a ninguna señalética.'),
          ),
        );
        await Future.delayed(const Duration(seconds: 2));
        if (mounted) {
          setState(() {
            _processing = false;
          });
        }
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error al consultar el código QR.')),
        );
        setState(() {
          _processing = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Escanear QR')),
      body: MobileScanner(
        errorBuilder: (context, error) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No se pudo acceder a la cámara. Revisa los permisos en los ajustes del dispositivo.',
                textAlign: TextAlign.center,
              ),
            ),
          );
        },
        onDetect: _onDetect,
      ),
    );
  }
}