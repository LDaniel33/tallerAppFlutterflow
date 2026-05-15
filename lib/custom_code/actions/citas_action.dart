// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart';

Future<String> citasAction(
  DateTime? fechaCita,
  String? hora,
) async {
  try {
    final firestore = FirebaseFirestore.instance;

    QuerySnapshot lista = await firestore.collection('Cita').get();

    for (QueryDocumentSnapshot doc in lista.docs) {
      DateTime fechaDB = (doc.get('FechaCita') as Timestamp).toDate();

      String horaDB = doc.get('Hora').toString();

      if (DateUtils.isSameDay(fechaDB, fechaCita) && horaDB == hora) {
        return "NO";
      }
    }

    return "SI";
  } catch (e) {
    return "ERROR";
  }
}
