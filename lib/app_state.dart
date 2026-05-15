import 'package:flutter/material.dart';
import '/backend/backend.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  DocumentReference? _varRol;
  DocumentReference? get varRol => _varRol;
  set varRol(DocumentReference? value) {
    _varRol = value;
  }

  DocumentReference? _varEstado;
  DocumentReference? get varEstado => _varEstado;
  set varEstado(DocumentReference? value) {
    _varEstado = value;
  }

  String _rol = '';
  String get rol => _rol;
  set rol(String value) {
    _rol = value;
  }

  DocumentReference? _varCreadoPor;
  DocumentReference? get varCreadoPor => _varCreadoPor;
  set varCreadoPor(DocumentReference? value) {
    _varCreadoPor = value;
  }

  DocumentReference? _varProveedor;
  DocumentReference? get varProveedor => _varProveedor;
  set varProveedor(DocumentReference? value) {
    _varProveedor = value;
  }

  String _video = '';
  String get video => _video;
  set video(String value) {
    _video = value;
  }
}
