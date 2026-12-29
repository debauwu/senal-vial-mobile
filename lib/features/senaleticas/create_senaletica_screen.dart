import 'package:flutter/material.dart';
import '../../data/firebase_service.dart';
import '../../data/models.dart';

class CreateSenaleticaScreen extends StatefulWidget {
  const CreateSenaleticaScreen({super.key});

  @override
  State<CreateSenaleticaScreen> createState() => _CreateSenaleticaScreenState();
}

class _CreateSenaleticaScreenState extends State<CreateSenaleticaScreen> {
  final _formKey = GlobalKey<FormState>();
  final _idController = TextEditingController();
  final _nombreController = TextEditingController();
  final _descripcionController = TextEditingController();
  final _ubicacionController = TextEditingController();
  final _service = FirebaseService();
  String _estado = 'Bueno';
  bool _saving = false;

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
    });
    final id = _idController.text.trim().toUpperCase();
    try {
      final existe = await _service.getSenaleticaPorId(id);
      if (existe != null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Ese identificador ya existe.')),
          );
        }
        return;
      }
      final nueva = Senaletica(
        id: id,
        codigoQR: id,
        nombre: _nombreController.text.trim(),
        descripcion: _descripcionController.text.trim(),
        ubicacionTexto: _ubicacionController.text.trim(),
        estadoActual: _estado,
        fechaInstalacion: DateTime.now(),
      );
      await _service.crearSenaletica(nueva);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Señalética guardada correctamente.')),
        );
        Navigator.pop(context);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo guardar. Revisa tu conexión.')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _idController.dispose();
    _nombreController.dispose();
    _descripcionController.dispose();
    _ubicacionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nueva Señalética')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _idController,
                decoration: const InputDecoration(
                  labelText: 'Identificador único (ej: SIG-0001)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Campo obligatorio.' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nombreController,
                decoration: const InputDecoration(
                  labelText: 'Nombre o tipo (ej: Disco Pare)',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Campo obligatorio.' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _descripcionController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Campo obligatorio.' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ubicacionController,
                decoration: const InputDecoration(
                  labelText: 'Ubicación de referencia',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Campo obligatorio.' : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _estado,
                decoration: const InputDecoration(
                  labelText: 'Estado actual',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Bueno', child: Text('Bueno')),
                  DropdownMenuItem(value: 'Regular', child: Text('Regular')),
                  DropdownMenuItem(value: 'Malo', child: Text('Malo')),
                ],
                onChanged: (val) {
                  if (val != null) {
                    setState(() {
                      _estado = val;
                    });
                  }
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _saving ? null : _guardar,
                  child: _saving
                      ? const CircularProgressIndicator()
                      : const Text('Guardar señalética'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}