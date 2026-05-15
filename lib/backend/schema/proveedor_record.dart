import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProveedorRecord extends FirestoreRecord {
  ProveedorRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "Telefono" field.
  int? _telefono;
  int get telefono => _telefono ?? 0;
  bool hasTelefono() => _telefono != null;

  // "Correo" field.
  String? _correo;
  String get correo => _correo ?? '';
  bool hasCorreo() => _correo != null;

  // "Direccion" field.
  String? _direccion;
  String get direccion => _direccion ?? '';
  bool hasDireccion() => _direccion != null;

  void _initializeFields() {
    _nombre = snapshotData['Nombre'] as String?;
    _telefono = castToType<int>(snapshotData['Telefono']);
    _correo = snapshotData['Correo'] as String?;
    _direccion = snapshotData['Direccion'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Proveedor');

  static Stream<ProveedorRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProveedorRecord.fromSnapshot(s));

  static Future<ProveedorRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProveedorRecord.fromSnapshot(s));

  static ProveedorRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProveedorRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProveedorRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProveedorRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProveedorRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProveedorRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProveedorRecordData({
  String? nombre,
  int? telefono,
  String? correo,
  String? direccion,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Nombre': nombre,
      'Telefono': telefono,
      'Correo': correo,
      'Direccion': direccion,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProveedorRecordDocumentEquality implements Equality<ProveedorRecord> {
  const ProveedorRecordDocumentEquality();

  @override
  bool equals(ProveedorRecord? e1, ProveedorRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.telefono == e2?.telefono &&
        e1?.correo == e2?.correo &&
        e1?.direccion == e2?.direccion;
  }

  @override
  int hash(ProveedorRecord? e) => const ListEquality()
      .hash([e?.nombre, e?.telefono, e?.correo, e?.direccion]);

  @override
  bool isValidKey(Object? o) => o is ProveedorRecord;
}
