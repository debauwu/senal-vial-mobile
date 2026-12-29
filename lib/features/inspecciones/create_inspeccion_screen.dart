import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/firebase_service.dart';
import '../../data/models.dart';

class CreateInspeccionScreen extends StatefulWidget {
  final Senaletica senaletica;

  const CreateInspeccionScreen({super.key, required this.senaletica});

  @override
  State<CreateInspeccionScreen> createState() => _CreateInspeccionScreenState();
}

class _CreateInspeccionScreenState extends State<CreateInspeccionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _observacionController = TextEditingController();
  final _recomendacionController = TextEditingController();
  final _picker = ImagePicker();
  final _service = FirebaseService();
  String _estado = 'Bueno';
  File? _fotoFile;
  bool _saving = false;

  Future<void> _tomarFoto() async {
    try {
      final picked = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 70,
      );
      if (picked != null && mounted) {
        setState(() {
          _fotoFile = File(picked.path);
        });
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo abrir la cámara. Revisa los permisos.'),
          ),
        );
      }
    }
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    if (_fotoFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Debes tomar una fotografía de evidencia.')),
      );
      return;
    }
    setState(() {
      _saving = true;
    });
    try {
      await _service.guardarInspeccionConFoto(
        senaleticaId: widget.senaletica.id,
        estadoConservacion: _estado,
        observacion: _observacionController.text,
        recomendacion: _recomendacionController.text,
        fotoFile: _fotoFile!,
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Inspección guardada con éxito.')),
        );
        Navigator.pop(context);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo guardar la inspección. Revisa tu conexión.'),
          ),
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
    _observacionController.dispose();
    _recomendacionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inspeccionar ${widget.senaletica.id}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              DropdownButtonFormField<String>(
                value: _estado,
                decoration: const InputDecoration(
                  labelText: 'Estado de conservación',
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
              const SizedBox(height: 12),
              TextFormField(
                controller: _observacionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Observación técnica',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Campo obligatorio.' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _recomendacionController,
                maxLines: 2,
                decoration: const InputDecoration(
                  labelText: 'Recomendación',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              if (_fotoFile != null)
                Image.file(_fotoFile!, height: 220, fit: BoxFit.cover)
              else
                Container(
                  height: 140,
                  color: Colors.grey.shade200,
                  alignment: Alignment.center,
                  child: const Text('Sin fotografía capturada'),
                ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _tomarFoto,
                icon: const Icon(Icons.camera_alt),
                label: const Text('Tomar fotografía'),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _saving ? null : _guardar,
                  child: _saving
                      ? const CircularProgressIndicator()
                      : const Text('Guardar inspección'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}