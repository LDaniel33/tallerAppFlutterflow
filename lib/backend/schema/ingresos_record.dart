import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IngresosRecord extends FirestoreRecord {
  IngresosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "Monto" field.
  double? _monto;
  double get monto => _monto ?? 0.0;
  bool hasMonto() => _monto != null;

  // "Saldo_Pendiente" field.
  double? _saldoPendiente;
  double get saldoPendiente => _saldoPendiente ?? 0.0;
  bool hasSaldoPendiente() => _saldoPendiente != null;

  // "Estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "Fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  // "CreadoPor" field.
  DocumentReference? _creadoPor;
  DocumentReference? get creadoPor => _creadoPor;
  bool hasCreadoPor() => _creadoPor != null;

  void _initializeFields() {
    _descripcion = snapshotData['Descripcion'] as String?;
    _monto = castToType<double>(snapshotData['Monto']);
    _saldoPendiente = castToType<double>(snapshotData['Saldo_Pendiente']);
    _estado = snapshotData['Estado'] as String?;
    _fecha = snapshotData['Fecha'] as DateTime?;
    _creadoPor = snapshotData['CreadoPor'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Ingresos');

  static Stream<IngresosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => IngresosRecord.fromSnapshot(s));

  static Future<IngresosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => IngresosRecord.fromSnapshot(s));

  static IngresosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      IngresosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IngresosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IngresosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IngresosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IngresosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createIngresosRecordData({
  String? descripcion,
  double? monto,
  double? saldoPendiente,
  String? estado,
  DateTime? fecha,
  DocumentReference? creadoPor,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Descripcion': descripcion,
      'Monto': monto,
      'Saldo_Pendiente': saldoPendiente,
      'Estado': estado,
      'Fecha': fecha,
      'CreadoPor': creadoPor,
    }.withoutNulls,
  );

  return firestoreData;
}

class IngresosRecordDocumentEquality implements Equality<IngresosRecord> {
  const IngresosRecordDocumentEquality();

  @override
  bool equals(IngresosRecord? e1, IngresosRecord? e2) {
    return e1?.descripcion == e2?.descripcion &&
        e1?.monto == e2?.monto &&
        e1?.saldoPendiente == e2?.saldoPendiente &&
        e1?.estado == e2?.estado &&
        e1?.fecha == e2?.fecha &&
        e1?.creadoPor == e2?.creadoPor;
  }

  @override
  int hash(IngresosRecord? e) => const ListEquality().hash([
        e?.descripcion,
        e?.monto,
        e?.saldoPendiente,
        e?.estado,
        e?.fecha,
        e?.creadoPor
      ]);

  @override
  bool isValidKey(Object? o) => o is IngresosRecord;
}
