import 'package:cloud_firestore/cloud_firestore.dart';

class Senaletica {
  final String id;
  final String codigoQR;
  final String nombre;
  final String descripcion;
  final String ubicacionTexto;
  final String estadoActual;
  final DateTime? fechaInstalacion;
  final bool activa;

  Senaletica({
    required this.id,
    required this.codigoQR,
    required this.nombre,
    required this.descripcion,
    required this.ubicacionTexto,
    required this.estadoActual,
    this.fechaInstalacion,
    this.activa = true,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'codigoQR': codigoQR,
      'nombre': nombre,
      'descripcion': descripcion,
      'ubicacionTexto': ubicacionTexto,
      'estadoActual': estadoActual,
      'fechaInstalacion': fechaInstalacion != null
          ? Timestamp.fromDate(fechaInstalacion!)
          : FieldValue.serverTimestamp(),
      'activa': activa,
    };
  }

  factory Senaletica.fromMap(Map<String, dynamic> map, String docId) {
    final ts = map['fechaInstalacion'];
    return Senaletica(
      id: map['id'] ?? docId,
      codigoQR: map['codigoQR'] ?? docId,
      nombre: map['nombre'] ?? '',
      descripcion: map['descripcion'] ?? '',
      ubicacionTexto: map['ubicacionTexto'] ?? '',
      estadoActual: map['estadoActual'] ?? 'Bueno',
      fechaInstalacion: ts is Timestamp ? ts.toDate() : null,
      activa: map['activa'] ?? true,
    );
  }
}

class Inspeccion {
  final String id;
  final String senaleticaId;
  final String tecnicoUid;
  final String tecnicoEmail;
  final DateTime fechaHora;
  final String estadoConservacion;
  final String observacion;
  final String recomendacion;
  final String fotoPath;
  final String fotoUrl;

  Inspeccion({
    required this.id,
    required this.senaleticaId,
    required this.tecnicoUid,
    required this.tecnicoEmail,
    required this.fechaHora,
    required this.estadoConservacion,
    required this.observacion,
    required this.recomendacion,
    required this.fotoPath,
    required this.fotoUrl,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'senaleticaId': senaleticaId,
      'tecnicoUid': tecnicoUid,
      'tecnicoEmail': tecnicoEmail,
      'fechaHora': Timestamp.fromDate(fechaHora),
      'estadoConservacion': estadoConservacion,
      'observacion': observacion,
      'recomendacion': recomendacion,
      'fotoPath': fotoPath,
      'fotoUrl': fotoUrl,
    };
  }

  factory Inspeccion.fromMap(Map<String, dynamic> map, String docId) {
    final ts = map['fechaHora'];
    return Inspeccion(
      id: map['id'] ?? docId,
      senaleticaId: map['senaleticaId'] ?? '',
      tecnicoUid: map['tecnicoUid'] ?? '',
      tecnicoEmail: map['tecnicoEmail'] ?? '',
      fechaHora: ts is Timestamp ? ts.toDate() : DateTime.now(),
      estadoConservacion: map['estadoConservacion'] ?? 'Bueno',
      observacion: map['observacion'] ?? '',
      recomendacion: map['recomendacion'] ?? '',
      fotoPath: map['fotoPath'] ?? '',
      fotoUrl: map['fotoUrl'] ?? '',
    );
  }
}