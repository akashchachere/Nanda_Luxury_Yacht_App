import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/profile_setting_items/profile_setting_items_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/permissions_util.dart';
import '/index.dart';
import 'profile_widget.dart' show ProfileWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileModel extends FlutterFlowModel<ProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for lnamefi widget.
  FocusNode? lnamefiFocusNode;
  TextEditingController? lnamefiTextController;
  String? Function(BuildContext, String?)? lnamefiTextControllerValidator;
  // State field(s) for phonefi widget.
  FocusNode? phonefiFocusNode;
  TextEditingController? phonefiTextController;
  String? Function(BuildContext, String?)? phonefiTextControllerValidator;
  // State field(s) for fnamefi widget.
  FocusNode? fnamefiFocusNode;
  TextEditingController? fnamefiTextController;
  String? Function(BuildContext, String?)? fnamefiTextControllerValidator;
  // Model for ProfileSettingItems component.
  late ProfileSettingItemsModel profileSettingItemsModel1;
  // Model for ProfileSettingItems component.
  late ProfileSettingItemsModel profileSettingItemsModel2;
  // Model for ProfileSettingItems component.
  late ProfileSettingItemsModel profileSettingItemsModel3;
  // Model for ProfileSettingItems component.
  late ProfileSettingItemsModel profileSettingItemsModel4;

  @override
  void initState(BuildContext context) {
    profileSettingItemsModel1 = createModel(
      context,
      () => ProfileSettingItemsModel(),
    );
    profileSettingItemsModel2 = createModel(
      context,
      () => ProfileSettingItemsModel(),
    );
    profileSettingItemsModel3 = createModel(
      context,
      () => ProfileSettingItemsModel(),
    );
    profileSettingItemsModel4 = createModel(
      context,
      () => ProfileSettingItemsModel(),
    );
  }

  @override
  void dispose() {
    lnamefiFocusNode?.dispose();
    lnamefiTextController?.dispose();

    phonefiFocusNode?.dispose();
    phonefiTextController?.dispose();

    fnamefiFocusNode?.dispose();
    fnamefiTextController?.dispose();

    profileSettingItemsModel1.dispose();
    profileSettingItemsModel2.dispose();
    profileSettingItemsModel3.dispose();
    profileSettingItemsModel4.dispose();
  }
}
