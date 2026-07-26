import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/rous_widget.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'yachtbooking_widget.dart' show YachtbookingWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

class YachtbookingModel extends FlutterFlowModel<YachtbookingWidget> {
  ///  Local state fields for this page.

  int? daysVar = 1;

  double? totalPriceVar;

  String? yimgg;

  String? ydecc;

  String? yprices;

  DateTime? ychk;

  DateTime? ychkin;

  DateTime? selecteddate;

  DateTime? selectedend;

  List<String> sp = ['pending', 'accepted'];
  void addToSp(String item) => sp.add(item);
  void removeFromSp(String item) => sp.remove(item);
  void removeAtIndexFromSp(int index) => sp.removeAt(index);
  void insertAtIndexInSp(int index, String item) => sp.insert(index, item);
  void updateSpAtIndex(int index, Function(String) updateFn) =>
      sp[index] = updateFn(sp[index]);

  int? nop;

  int? calculatedPrice;

  double? finalAmount;

  RoutePriceStruct? selectedRoute;
  void updateSelectedRouteStruct(Function(RoutePriceStruct) updateFn) {
    updateFn(selectedRoute ??= RoutePriceStruct());
  }

  RoutePriceStruct? sra;
  void updateSraStruct(Function(RoutePriceStruct) updateFn) {
    updateFn(sra ??= RoutePriceStruct());
  }

  int selectedIndex = -1;

  int bookingHours = 0;

  double baseAmount = 0.0;

  double gstAmount = 0.0;

  double finalAmoun = 0.0;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  DateTime? datePicked;
  // State field(s) for CountController widget.
  int? countControllerValue;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  String? _textController1Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Full Name is required';
    }

    if (!RegExp('^[a-zA-Z]{2,}(?: [a-zA-Z]+)*\$').hasMatch(val)) {
      return 'Enter a valid name (minimum 2 letters, alphabets only)\n';
    }
    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  String? _textController2Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Phone Number is required';
    }

    if (!RegExp('^[6-9]\\d{9}\$').hasMatch(val)) {
      return 'Enter a valid 10-digit mobile number\n';
    }
    return null;
  }

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode3;
  TextEditingController? textController3;
  String? Function(BuildContext, String?)? textController3Validator;
  String? _textController3Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Email Address is required';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Provide a valid email';
    }
    return null;
  }

  // State field(s) for guests widget.
  int? guestsValue;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode4;
  TextEditingController? textController4;
  String? Function(BuildContext, String?)? textController4Validator;
  String? _textController4Validator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Special Requests (Optional) is required';
    }

    return null;
  }

  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  BookRecord? field;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  BookRecord? vendsss;

  @override
  void initState(BuildContext context) {
    textController1Validator = _textController1Validator;
    textController2Validator = _textController2Validator;
    textController3Validator = _textController3Validator;
    textController4Validator = _textController4Validator;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    textFieldFocusNode3?.dispose();
    textController3?.dispose();

    textFieldFocusNode4?.dispose();
    textController4?.dispose();
  }
}
