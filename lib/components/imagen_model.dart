import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import 'imagen_widget.dart' show ImagenWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ImagenModel extends FlutterFlowModel<ImagenWidget> {
  ///  State fields for stateful widgets in this component.

  bool isDataUploading_uploadData90avideos = false;
  FFUploadedFile uploadedLocalFile_uploadData90avideos =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData90avideos = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
