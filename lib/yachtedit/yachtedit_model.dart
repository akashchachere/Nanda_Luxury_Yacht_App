import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'yachtedit_widget.dart' show YachteditWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class YachteditModel extends FlutterFlowModel<YachteditWidget> {
  ///  Local state fields for this page.
  ///  mmm
  String? yname = '';

  /// mmm
  int? yprice;

  /// mmm
  String? ydesc = '';

  /// mm
  List<String> ameneties = [];
  void addToAmeneties(String item) => ameneties.add(item);
  void removeFromAmeneties(String item) => ameneties.remove(item);
  void removeAtIndexFromAmeneties(int index) => ameneties.removeAt(index);
  void insertAtIndexInAmeneties(int index, String item) =>
      ameneties.insert(index, item);
  void updateAmenetiesAtIndex(int index, Function(String) updateFn) =>
      ameneties[index] = updateFn(ameneties[index]);

  /// kkk
  int? ycapacity;

  /// mmm
  String? ytype = 'yacht type';

  /// mmm
  int? yyear;

  bool show = true;

  List<String> yachtDraftId = [];
  void addToYachtDraftId(String item) => yachtDraftId.add(item);
  void removeFromYachtDraftId(String item) => yachtDraftId.remove(item);
  void removeAtIndexFromYachtDraftId(int index) => yachtDraftId.removeAt(index);
  void insertAtIndexInYachtDraftId(int index, String item) =>
      yachtDraftId.insert(index, item);
  void updateYachtDraftIdAtIndex(int index, Function(String) updateFn) =>
      yachtDraftId[index] = updateFn(yachtDraftId[index]);

  List<String> uploadedUrl = ['[]'];
  void addToUploadedUrl(String item) => uploadedUrl.add(item);
  void removeFromUploadedUrl(String item) => uploadedUrl.remove(item);
  void removeAtIndexFromUploadedUrl(int index) => uploadedUrl.removeAt(index);
  void insertAtIndexInUploadedUrl(int index, String item) =>
      uploadedUrl.insert(index, item);
  void updateUploadedUrlAtIndex(int index, Function(String) updateFn) =>
      uploadedUrl[index] = updateFn(uploadedUrl[index]);

  List<String> draftImages = [];
  void addToDraftImages(String item) => draftImages.add(item);
  void removeFromDraftImages(String item) => draftImages.remove(item);
  void removeAtIndexFromDraftImages(int index) => draftImages.removeAt(index);
  void insertAtIndexInDraftImages(int index, String item) =>
      draftImages.insert(index, item);
  void updateDraftImagesAtIndex(int index, Function(String) updateFn) =>
      draftImages[index] = updateFn(draftImages[index]);

  bool showPreview = false;

  String? yloca;

  String? yachtime;

  String? yahctDay;

  String ybomb = 'Bombay';

  List<String> selectedItem = [];
  void addToSelectedItem(String item) => selectedItem.add(item);
  void removeFromSelectedItem(String item) => selectedItem.remove(item);
  void removeAtIndexFromSelectedItem(int index) => selectedItem.removeAt(index);
  void insertAtIndexInSelectedItem(int index, String item) =>
      selectedItem.insert(index, item);
  void updateSelectedItemAtIndex(int index, Function(String) updateFn) =>
      selectedItem[index] = updateFn(selectedItem[index]);

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for yachtnam widget.
  FocusNode? yachtnamFocusNode;
  TextEditingController? yachtnamTextController;
  String? Function(BuildContext, String?)? yachtnamTextControllerValidator;
  // State field(s) for Captainam widget.
  FocusNode? captainamFocusNode;
  TextEditingController? captainamTextController;
  String? Function(BuildContext, String?)? captainamTextControllerValidator;
  // State field(s) for Companynam widget.
  FocusNode? companynamFocusNode;
  TextEditingController? companynamTextController;
  String? Function(BuildContext, String?)? companynamTextControllerValidator;
  // State field(s) for yachtpric widget.
  FocusNode? yachtpricFocusNode;
  TextEditingController? yachtpricTextController;
  String? Function(BuildContext, String?)? yachtpricTextControllerValidator;
  // State field(s) for yprice03 widget.
  FocusNode? yprice03FocusNode;
  TextEditingController? yprice03TextController;
  String? Function(BuildContext, String?)? yprice03TextControllerValidator;
  // State field(s) for yachttime widget.
  FocusNode? yachttimeFocusNode;
  TextEditingController? yachttimeTextController;
  String? Function(BuildContext, String?)? yachttimeTextControllerValidator;
  // State field(s) for yachtday widget.
  FocusNode? yachtdayFocusNode;
  TextEditingController? yachtdayTextController;
  String? Function(BuildContext, String?)? yachtdayTextControllerValidator;
  // State field(s) for yachtcapacity widget.
  FocusNode? yachtcapacityFocusNode;
  TextEditingController? yachtcapacityTextController;
  String? Function(BuildContext, String?)? yachtcapacityTextControllerValidator;
  // State field(s) for yachtpickuppoint widget.
  FocusNode? yachtpickuppointFocusNode;
  TextEditingController? yachtpickuppointTextController;
  String? Function(BuildContext, String?)?
  yachtpickuppointTextControllerValidator;
  // State field(s) for yachtdesc widget.
  FocusNode? yachtdescFocusNode;
  TextEditingController? yachtdescTextController;
  String? Function(BuildContext, String?)? yachtdescTextControllerValidator;
  // State field(s) for yachtdisc widget.
  FocusNode? yachtdiscFocusNode;
  TextEditingController? yachtdiscTextController;
  String? Function(BuildContext, String?)? yachtdiscTextControllerValidator;
  // State field(s) for yachtspldisc widget.
  FocusNode? yachtspldiscFocusNode;
  TextEditingController? yachtspldiscTextController;
  String? Function(BuildContext, String?)? yachtspldiscTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    yachtnamFocusNode?.dispose();
    yachtnamTextController?.dispose();

    captainamFocusNode?.dispose();
    captainamTextController?.dispose();

    companynamFocusNode?.dispose();
    companynamTextController?.dispose();

    yachtpricFocusNode?.dispose();
    yachtpricTextController?.dispose();

    yprice03FocusNode?.dispose();
    yprice03TextController?.dispose();

    yachttimeFocusNode?.dispose();
    yachttimeTextController?.dispose();

    yachtdayFocusNode?.dispose();
    yachtdayTextController?.dispose();

    yachtcapacityFocusNode?.dispose();
    yachtcapacityTextController?.dispose();

    yachtpickuppointFocusNode?.dispose();
    yachtpickuppointTextController?.dispose();

    yachtdescFocusNode?.dispose();
    yachtdescTextController?.dispose();

    yachtdiscFocusNode?.dispose();
    yachtdiscTextController?.dispose();

    yachtspldiscFocusNode?.dispose();
    yachtspldiscTextController?.dispose();
  }
}
