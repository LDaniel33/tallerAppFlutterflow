import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VehiculosRecord extends FirestoreRecord {
  VehiculosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "NombreCliente" field.
  String? _nombreCliente;
  String get nombreCliente => _nombreCliente ?? '';
  bool hasNombreCliente() => _nombreCliente != null;

  // "Telefono" field.
  int? _telefono;
  int get telefono => _telefono ?? 0;
  bool hasTelefono() => _telefono != null;

  // "Cedula" field.
  String? _cedula;
  String get cedula => _cedula ?? '';
  bool hasCedula() => _cedula != null;

  // "Placa" field.
  String? _placa;
  String get placa => _placa ?? '';
  bool hasPlaca() => _placa != null;

  // "Marca" field.
  String? _marca;
  String get marca => _marca ?? '';
  bool hasMarca() => _marca != null;

  // "Modelo" field.
  String? _modelo;
  String get modelo => _modelo ?? '';
  bool hasModelo() => _modelo != null;

  // "Anio" field.
  int? _anio;
  int get anio => _anio ?? 0;
  bool hasAnio() => _anio != null;

  // "Problema" field.
  String? _problema;
  String get problema => _problema ?? '';
  bool hasProblema() => _problema != null;

  // "Revision" field.
  String? _revision;
  String get revision => _revision ?? '';
  bool hasRevision() => _revision != null;

  // "Estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "Email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "video" field.
  String? _video;
  String get video => _video ?? '';
  bool hasVideo() => _video != null;

  void _initializeFields() {
    _nombreCliente = snapshotData['NombreCliente'] as String?;
    _telefono = castToType<int>(snapshotData['Telefono']);
    _cedula = snapshotData['Cedula'] as String?;
    _placa = snapshotData['Placa'] as String?;
    _marca = snapshotData['Marca'] as String?;
    _modelo = snapshotData['Modelo'] as String?;
    _anio = castToType<int>(snapshotData['Anio']);
    _problema = snapshotData['Problema'] as String?;
    _revision = snapshotData['Revision'] as String?;
    _estado = snapshotData['Estado'] as String?;
    _email = snapshotData['Email'] as String?;
    _video = snapshotData['video'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Vehiculos');

  static Stream<VehiculosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VehiculosRecord.fromSnapshot(s));

  static Future<VehiculosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VehiculosRecord.fromSnapshot(s));

  static VehiculosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      VehiculosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VehiculosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VehiculosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VehiculosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VehiculosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVehiculosRecordData({
  String? nombreCliente,
  int? telefono,
  String? cedula,
  String? placa,
  String? marca,
  String? modelo,
  int? anio,
  String? problema,
  String? revision,
  String? estado,
  String? email,
  String? video,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'NombreCliente': nombreCliente,
      'Telefono': telefono,
      'Cedula': cedula,
      'Placa': placa,
      'Marca': marca,
      'Modelo': modelo,
      'Anio': anio,
      'Problema': problema,
      'Revision': revision,
      'Estado': estado,
      'Email': email,
      'video': video,
    }.withoutNulls,
  );

  return firestoreData;
}

class VehiculosRecordDocumentEquality implements Equality<VehiculosRecord> {
  const VehiculosRecordDocumentEquality();

  @override
  bool equals(VehiculosRecord? e1, VehiculosRecord? e2) {
    return e1?.nombreCliente == e2?.nombreCliente &&
        e1?.telefono == e2?.telefono &&
        e1?.cedula == e2?.cedula &&
        e1?.placa == e2?.placa &&
        e1?.marca == e2?.marca &&
        e1?.modelo == e2?.modelo &&
        e1?.anio == e2?.anio &&
        e1?.problema == e2?.problema &&
        e1?.revision == e2?.revision &&
        e1?.estado == e2?.estado &&
        e1?.email == e2?.email &&
        e1?.video == e2?.video;
  }

  @override
  int hash(VehiculosRecord? e) => const ListEquality().hash([
        e?.nombreCliente,
        e?.telefono,
        e?.cedula,
        e?.placa,
        e?.marca,
        e?.modelo,
        e?.anio,
        e?.problema,
        e?.revision,
        e?.estado,
        e?.email,
        e?.video
      ]);

  @override
  bool isValidKey(Object? o) => o is VehiculosRecord;
}
