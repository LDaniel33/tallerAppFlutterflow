import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CitaRecord extends FirestoreRecord {
  CitaRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "NombreCliente" field.
  String? _nombreCliente;
  String get nombreCliente => _nombreCliente ?? '';
  bool hasNombreCliente() => _nombreCliente != null;

  // "Cedula" field.
  String? _cedula;
  String get cedula => _cedula ?? '';
  bool hasCedula() => _cedula != null;

  // "FechaCita" field.
  DateTime? _fechaCita;
  DateTime? get fechaCita => _fechaCita;
  bool hasFechaCita() => _fechaCita != null;

  // "Telefono" field.
  int? _telefono;
  int get telefono => _telefono ?? 0;
  bool hasTelefono() => _telefono != null;

  // "Email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "Servicio" field.
  String? _servicio;
  String get servicio => _servicio ?? '';
  bool hasServicio() => _servicio != null;

  // "EstadoCita" field.
  String? _estadoCita;
  String get estadoCita => _estadoCita ?? '';
  bool hasEstadoCita() => _estadoCita != null;

  // "CreadoPor" field.
  DocumentReference? _creadoPor;
  DocumentReference? get creadoPor => _creadoPor;
  bool hasCreadoPor() => _creadoPor != null;

  // "Hora" field.
  String? _hora;
  String get hora => _hora ?? '';
  bool hasHora() => _hora != null;

  void _initializeFields() {
    _nombreCliente = snapshotData['NombreCliente'] as String?;
    _cedula = snapshotData['Cedula'] as String?;
    _fechaCita = snapshotData['FechaCita'] as DateTime?;
    _telefono = castToType<int>(snapshotData['Telefono']);
    _email = snapshotData['Email'] as String?;
    _servicio = snapshotData['Servicio'] as String?;
    _estadoCita = snapshotData['EstadoCita'] as String?;
    _creadoPor = snapshotData['CreadoPor'] as DocumentReference?;
    _hora = snapshotData['Hora'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Cita');

  static Stream<CitaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CitaRecord.fromSnapshot(s));

  static Future<CitaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CitaRecord.fromSnapshot(s));

  static CitaRecord fromSnapshot(DocumentSnapshot snapshot) => CitaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CitaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CitaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CitaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CitaRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCitaRecordData({
  String? nombreCliente,
  String? cedula,
  DateTime? fechaCita,
  int? telefono,
  String? email,
  String? servicio,
  String? estadoCita,
  DocumentReference? creadoPor,
  String? hora,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'NombreCliente': nombreCliente,
      'Cedula': cedula,
      'FechaCita': fechaCita,
      'Telefono': telefono,
      'Email': email,
      'Servicio': servicio,
      'EstadoCita': estadoCita,
      'CreadoPor': creadoPor,
      'Hora': hora,
    }.withoutNulls,
  );

  return firestoreData;
}

class CitaRecordDocumentEquality implements Equality<CitaRecord> {
  const CitaRecordDocumentEquality();

  @override
  bool equals(CitaRecord? e1, CitaRecord? e2) {
    return e1?.nombreCliente == e2?.nombreCliente &&
        e1?.cedula == e2?.cedula &&
        e1?.fechaCita == e2?.fechaCita &&
        e1?.telefono == e2?.telefono &&
        e1?.email == e2?.email &&
        e1?.servicio == e2?.servicio &&
        e1?.estadoCita == e2?.estadoCita &&
        e1?.creadoPor == e2?.creadoPor &&
        e1?.hora == e2?.hora;
  }

  @override
  int hash(CitaRecord? e) => const ListEquality().hash([
        e?.nombreCliente,
        e?.cedula,
        e?.fechaCita,
        e?.telefono,
        e?.email,
        e?.servicio,
        e?.estadoCita,
        e?.creadoPor,
        e?.hora
      ]);

  @override
  bool isValidKey(Object? o) => o is CitaRecord;
}
