import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/modificar_egreso_widget.dart';
import '/components/modificar_ingreso_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import 'contabilidad_widget.dart' show ContabilidadWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ContabilidadModel extends FlutterFlowModel<ContabilidadWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for descriptingres widget.
  FocusNode? descriptingresFocusNode;
  TextEditingController? descriptingresTextController;
  String? Function(BuildContext, String?)?
      descriptingresTextControllerValidator;
  DateTime? datePicked1;
  // State field(s) for TextFiFechaingre widget.
  FocusNode? textFiFechaingreFocusNode;
  TextEditingController? textFiFechaingreTextController;
  String? Function(BuildContext, String?)?
      textFiFechaingreTextControllerValidator;
  // State field(s) for montoIngre widget.
  FocusNode? montoIngreFocusNode;
  TextEditingController? montoIngreTextController;
  String? Function(BuildContext, String?)? montoIngreTextControllerValidator;
  // State field(s) for montpendiente widget.
  FocusNode? montpendienteFocusNode;
  TextEditingController? montpendienteTextController;
  String? Function(BuildContext, String?)? montpendienteTextControllerValidator;
  // State field(s) for estadoIngreso widget.
  String? estadoIngresoValue;
  FormFieldController<String>? estadoIngresoValueController;
  // State field(s) for creadopor widget.
  String? creadoporValue;
  FormFieldController<String>? creadoporValueController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsersRecord? consultaUsuario;
  // State field(s) for descripEgre widget.
  FocusNode? descripEgreFocusNode;
  TextEditingController? descripEgreTextController;
  String? Function(BuildContext, String?)? descripEgreTextControllerValidator;
  DateTime? datePicked2;
  // State field(s) for TextFiFechaengre widget.
  FocusNode? textFiFechaengreFocusNode;
  TextEditingController? textFiFechaengreTextController;
  String? Function(BuildContext, String?)?
      textFiFechaengreTextControllerValidator;
  // State field(s) for montoengreso widget.
  FocusNode? montoengresoFocusNode;
  TextEditingController? montoengresoTextController;
  String? Function(BuildContext, String?)? montoengresoTextControllerValidator;
  // State field(s) for cantidad widget.
  FocusNode? cantidadFocusNode;
  TextEditingController? cantidadTextController;
  String? Function(BuildContext, String?)? cantidadTextControllerValidator;
  // State field(s) for creadoporegr widget.
  String? creadoporegrValue1;
  FormFieldController<String>? creadoporegrValueController1;
  // State field(s) for creadoporegr widget.
  String? creadoporegrValue2;
  FormFieldController<String>? creadoporegrValueController2;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsersRecord? creadoporengre;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    descriptingresFocusNode?.dispose();
    descriptingresTextController?.dispose();

    textFiFechaingreFocusNode?.dispose();
    textFiFechaingreTextController?.dispose();

    montoIngreFocusNode?.dispose();
    montoIngreTextController?.dispose();

    montpendienteFocusNode?.dispose();
    montpendienteTextController?.dispose();

    descripEgreFocusNode?.dispose();
    descripEgreTextController?.dispose();

    textFiFechaengreFocusNode?.dispose();
    textFiFechaengreTextController?.dispose();

    montoengresoFocusNode?.dispose();
    montoengresoTextController?.dispose();

    cantidadFocusNode?.dispose();
    cantidadTextController?.dispose();
  }
}
