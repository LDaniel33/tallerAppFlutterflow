import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'modificar_usuario_widget.dart' show ModificarUsuarioWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ModificarUsuarioModel extends FlutterFlowModel<ModificarUsuarioWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for nombre widget.
  FocusNode? nombreFocusNode;
  TextEditingController? nombreTextController;
  String? Function(BuildContext, String?)? nombreTextControllerValidator;
  // State field(s) for cedula widget.
  FocusNode? cedulaFocusNode;
  TextEditingController? cedulaTextController;
  String? Function(BuildContext, String?)? cedulaTextControllerValidator;
  // State field(s) for correo widget.
  FocusNode? correoFocusNode;
  TextEditingController? correoTextController;
  String? Function(BuildContext, String?)? correoTextControllerValidator;
  // State field(s) for contra widget.
  FocusNode? contraFocusNode;
  TextEditingController? contraTextController;
  late bool contraVisibility;
  String? Function(BuildContext, String?)? contraTextControllerValidator;
  // State field(s) for usuarioLogin widget.
  FocusNode? usuarioLoginFocusNode;
  TextEditingController? usuarioLoginTextController;
  String? Function(BuildContext, String?)? usuarioLoginTextControllerValidator;
  // State field(s) for rol widget.
  String? rolValue;
  FormFieldController<String>? rolValueController;
  // State field(s) for estado widget.
  String? estadoValue;
  FormFieldController<String>? estadoValueController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  RolesRecord? salidaConsultaRol;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  EstadosRecord? salidaConasultaEstado;

  @override
  void initState(BuildContext context) {
    contraVisibility = false;
  }

  @override
  void dispose() {
    nombreFocusNode?.dispose();
    nombreTextController?.dispose();

    cedulaFocusNode?.dispose();
    cedulaTextController?.dispose();

    correoFocusNode?.dispose();
    correoTextController?.dispose();

    contraFocusNode?.dispose();
    contraTextController?.dispose();

    usuarioLoginFocusNode?.dispose();
    usuarioLoginTextController?.dispose();
  }
}
