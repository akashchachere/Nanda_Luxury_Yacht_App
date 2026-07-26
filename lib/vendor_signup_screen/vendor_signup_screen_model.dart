import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'vendor_signup_screen_widget.dart' show VendorSignupScreenWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';

class VendorSignupScreenModel
    extends FlutterFlowModel<VendorSignupScreenWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for buisness widget.
  FocusNode? buisnessFocusNode;
  TextEditingController? buisnessTextController;
  String? Function(BuildContext, String?)? buisnessTextControllerValidator;
  // State field(s) for ofirst widget.
  FocusNode? ofirstFocusNode;
  TextEditingController? ofirstTextController;
  String? Function(BuildContext, String?)? ofirstTextControllerValidator;
  // State field(s) for olast widget.
  FocusNode? olastFocusNode;
  TextEditingController? olastTextController;
  String? Function(BuildContext, String?)? olastTextControllerValidator;
  // State field(s) for ven widget.
  FocusNode? venFocusNode;
  TextEditingController? venTextController;
  String? Function(BuildContext, String?)? venTextControllerValidator;
  // State field(s) for phn widget.
  FocusNode? phnFocusNode;
  TextEditingController? phnTextController;
  late MaskTextInputFormatter phnMask;
  String? Function(BuildContext, String?)? phnTextControllerValidator;
  // State field(s) for Badds widget.
  FocusNode? baddsFocusNode;
  TextEditingController? baddsTextController;
  String? Function(BuildContext, String?)? baddsTextControllerValidator;
  // State field(s) for lis widget.
  FocusNode? lisFocusNode;
  TextEditingController? lisTextController;
  String? Function(BuildContext, String?)? lisTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    buisnessFocusNode?.dispose();
    buisnessTextController?.dispose();

    ofirstFocusNode?.dispose();
    ofirstTextController?.dispose();

    olastFocusNode?.dispose();
    olastTextController?.dispose();

    venFocusNode?.dispose();
    venTextController?.dispose();

    phnFocusNode?.dispose();
    phnTextController?.dispose();

    baddsFocusNode?.dispose();
    baddsTextController?.dispose();

    lisFocusNode?.dispose();
    lisTextController?.dispose();
  }
}
