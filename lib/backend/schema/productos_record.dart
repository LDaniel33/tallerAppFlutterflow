import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProductosRecord extends FirestoreRecord {
  ProductosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "IdArticulo" field.
  String? _idArticulo;
  String get idArticulo => _idArticulo ?? '';
  bool hasIdArticulo() => _idArticulo != null;

  // "Descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "PrecioCompra" field.
  double? _precioCompra;
  double get precioCompra => _precioCompra ?? 0.0;
  bool hasPrecioCompra() => _precioCompra != null;

  // "PrecioVenta" field.
  double? _precioVenta;
  double get precioVenta => _precioVenta ?? 0.0;
  bool hasPrecioVenta() => _precioVenta != null;

  // "Stock" field.
  int? _stock;
  int get stock => _stock ?? 0;
  bool hasStock() => _stock != null;

  // "StockMinimo" field.
  int? _stockMinimo;
  int get stockMinimo => _stockMinimo ?? 0;
  bool hasStockMinimo() => _stockMinimo != null;

  // "Proveedor" field.
  DocumentReference? _proveedor;
  DocumentReference? get proveedor => _proveedor;
  bool hasProveedor() => _proveedor != null;

  void _initializeFields() {
    _nombre = snapshotData['Nombre'] as String?;
    _idArticulo = snapshotData['IdArticulo'] as String?;
    _descripcion = snapshotData['Descripcion'] as String?;
    _precioCompra = castToType<double>(snapshotData['PrecioCompra']);
    _precioVenta = castToType<double>(snapshotData['PrecioVenta']);
    _stock = castToType<int>(snapshotData['Stock']);
    _stockMinimo = castToType<int>(snapshotData['StockMinimo']);
    _proveedor = snapshotData['Proveedor'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Productos');

  static Stream<ProductosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProductosRecord.fromSnapshot(s));

  static Future<ProductosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProductosRecord.fromSnapshot(s));

  static ProductosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProductosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProductosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProductosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProductosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProductosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProductosRecordData({
  String? nombre,
  String? idArticulo,
  String? descripcion,
  double? precioCompra,
  double? precioVenta,
  int? stock,
  int? stockMinimo,
  DocumentReference? proveedor,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Nombre': nombre,
      'IdArticulo': idArticulo,
      'Descripcion': descripcion,
      'PrecioCompra': precioCompra,
      'PrecioVenta': precioVenta,
      'Stock': stock,
      'StockMinimo': stockMinimo,
      'Proveedor': proveedor,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProductosRecordDocumentEquality implements Equality<ProductosRecord> {
  const ProductosRecordDocumentEquality();

  @override
  bool equals(ProductosRecord? e1, ProductosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.idArticulo == e2?.idArticulo &&
        e1?.descripcion == e2?.descripcion &&
        e1?.precioCompra == e2?.precioCompra &&
        e1?.precioVenta == e2?.precioVenta &&
        e1?.stock == e2?.stock &&
        e1?.stockMinimo == e2?.stockMinimo &&
        e1?.proveedor == e2?.proveedor;
  }

  @override
  int hash(ProductosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.idArticulo,
        e?.descripcion,
        e?.precioCompra,
        e?.precioVenta,
        e?.stock,
        e?.stockMinimo,
        e?.proveedor
      ]);

  @override
  bool isValidKey(Object? o) => o is ProductosRecord;
}
