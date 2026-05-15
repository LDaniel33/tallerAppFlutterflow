import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "UsuarioLogin" field.
  String? _usuarioLogin;
  String get usuarioLogin => _usuarioLogin ?? '';
  bool hasUsuarioLogin() => _usuarioLogin != null;

  // "Contrasenna" field.
  String? _contrasenna;
  String get contrasenna => _contrasenna ?? '';
  bool hasContrasenna() => _contrasenna != null;

  // "Cedula" field.
  String? _cedula;
  String get cedula => _cedula ?? '';
  bool hasCedula() => _cedula != null;

  // "Rol" field.
  DocumentReference? _rol;
  DocumentReference? get rol => _rol;
  bool hasRol() => _rol != null;

  // "Estado" field.
  DocumentReference? _estado;
  DocumentReference? get estado => _estado;
  bool hasEstado() => _estado != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _usuarioLogin = snapshotData['UsuarioLogin'] as String?;
    _contrasenna = snapshotData['Contrasenna'] as String?;
    _cedula = snapshotData['Cedula'] as String?;
    _rol = snapshotData['Rol'] as DocumentReference?;
    _estado = snapshotData['Estado'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  DateTime? createdTime,
  String? phoneNumber,
  String? photoUrl,
  String? uid,
  String? displayName,
  String? usuarioLogin,
  String? contrasenna,
  String? cedula,
  DocumentReference? rol,
  DocumentReference? estado,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'photo_url': photoUrl,
      'uid': uid,
      'display_name': displayName,
      'UsuarioLogin': usuarioLogin,
      'Contrasenna': contrasenna,
      'Cedula': cedula,
      'Rol': rol,
      'Estado': estado,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.displayName == e2?.displayName &&
        e1?.usuarioLogin == e2?.usuarioLogin &&
        e1?.contrasenna == e2?.contrasenna &&
        e1?.cedula == e2?.cedula &&
        e1?.rol == e2?.rol &&
        e1?.estado == e2?.estado;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.createdTime,
        e?.phoneNumber,
        e?.photoUrl,
        e?.uid,
        e?.displayName,
        e?.usuarioLogin,
        e?.contrasenna,
        e?.cedula,
        e?.rol,
        e?.estado
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
