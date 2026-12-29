import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'models.dart';

class FirebaseService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<void> signIn(String email, String password) async {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Stream<List<Senaletica>> getSenaleticas() {
    return _db.collection('senaleticas').snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Senaletica.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  Future<Senaletica?> getSenaleticaPorId(String id) async {
    final cleanId = id.trim();
    final doc = await _db.collection('senaleticas').doc(cleanId).get();
    if (doc.exists && doc.data() != null) {
      return Senaletica.fromMap(doc.data()!, doc.id);
    }
    final query = await _db
        .collection('senaleticas')
        .where('codigoQR', isEqualTo: cleanId)
        .limit(1)
        .get();
    if (query.docs.isNotEmpty) {
      final first = query.docs.first;
      return Senaletica.fromMap(first.data(), first.id);
    }
    return null;
  }

  Future<void> crearSenaletica(Senaletica senaletica) async {
    await _db
        .collection('senaleticas')
        .doc(senaletica.id)
        .set(senaletica.toMap());
  }

  Stream<List<Inspeccion>> getInspecciones(String senaleticaId) {
    return _db
        .collection('inspecciones')
        .where('senaleticaId', isEqualTo: senaleticaId)
        .orderBy('fechaHora', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Inspeccion.fromMap(doc.data(), doc.id))
          .toList();
    });
  }

  Future<void> guardarInspeccionConFoto({
    required String senaleticaId,
    required String estadoConservacion,
    required String observacion,
    required String recomendacion,
    required File fotoFile,
  }) async {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('Debes iniciar sesión para registrar una inspección.');
    }

    final docRef = _db.collection('inspecciones').doc();
    final fotoPath = 'inspecciones/$senaleticaId/${docRef.id}.jpg';
    final storageRef = _storage.ref().child(fotoPath);

    await storageRef.putFile(fotoFile);
    final fotoUrl = await storageRef.getDownloadURL();

    final inspeccion = Inspeccion(
      id: docRef.id,
      senaleticaId: senaleticaId,
      tecnicoUid: user.uid,
      tecnicoEmail: user.email ?? '',
      fechaHora: DateTime.now(),
      estadoConservacion: estadoConservacion,
      observacion: observacion.trim(),
      recomendacion: recomendacion.trim(),
      fotoPath: fotoPath,
      fotoUrl: fotoUrl,
    );

    final batch = _db.batch();
    batch.set(docRef, inspeccion.toMap());
    batch.update(_db.collection('senaleticas').doc(senaleticaId), {
      'estadoActual': estadoConservacion,
    });
    await batch.commit();
  }
}