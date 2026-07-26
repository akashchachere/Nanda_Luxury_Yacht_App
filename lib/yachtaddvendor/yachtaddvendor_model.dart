import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/components/routecomp_widget.dart';
import '/flutter_flow/flutter_flow_checkbox_group.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'yachtaddvendor_widget.dart' show YachtaddvendorWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class YachtaddvendorModel extends FlutterFlowModel<YachtaddvendorWidget> {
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

  List<dynamic> selectedRoutes = [];
  void addToSelectedRoutes(dynamic item) => selectedRoutes.add(item);
  void removeFromSelectedRoutes(dynamic item) => selectedRoutes.remove(item);
  void removeAtIndexFromSelectedRoutes(int index) =>
      selectedRoutes.removeAt(index);
  void insertAtIndexInSelectedRoutes(int index, dynamic item) =>
      selectedRoutes.insert(index, item);
  void updateSelectedRoutesAtIndex(int index, Function(dynamic) updateFn) =>
      selectedRoutes[index] = updateFn(selectedRoutes[index]);

  double? tempRoutePrice;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for yachtname widget.
  FocusNode? yachtnameFocusNode;
  TextEditingController? yachtnameTextController;
  String? Function(BuildContext, String?)? yachtnameTextControllerValidator;
  String? _yachtnameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Yacht Name is required';
    }

    if (val.length < 2) {
      return 'Requires at least 2 characters.';
    }

    if (!RegExp('^[a-zA-Z]{2,}(?: [a-zA-Z]+)*\$').hasMatch(val)) {
      return 'Please enter a valid name (alphabets only)\n';
    }
    return null;
  }

  // State field(s) for Captainame widget.
  FocusNode? captainameFocusNode;
  TextEditingController? captainameTextController;
  String? Function(BuildContext, String?)? captainameTextControllerValidator;
  String? _captainameTextControllerValidator(
    BuildContext context,
    String? val,
  ) {
    if (val == null || val.isEmpty) {
      return 'Captain Name is required';
    }

    if (!RegExp('^[a-zA-Z]{2,}(?: [a-zA-Z]+)*\$').hasMatch(val)) {
      return 'Invalid text';
    }
    return null;
  }

  // State field(s) for Companyname widget.
  FocusNode? companynameFocusNode;
  TextEditingController? companynameTextController;
  String? Function(BuildContext, String?)? companynameTextControllerValidator;
  String? _companynameTextControllerValidator(
    BuildContext context,
    String? val,
  ) {
    if (val == null || val.isEmpty) {
      return 'Company Name is required';
    }

    if (!RegExp('^[a-zA-Z]{2,}(?: [a-zA-Z]+)*\$').hasMatch(val)) {
      return 'Invalid text';
    }
    return null;
  }

  // State field(s) for CompanyNumber widget.
  FocusNode? companyNumberFocusNode;
  TextEditingController? companyNumberTextController;
  String? Function(BuildContext, String?)? companyNumberTextControllerValidator;
  String? _companyNumberTextControllerValidator(
    BuildContext context,
    String? val,
  ) {
    if (val == null || val.isEmpty) {
      return 'Company Number for User Contact  is required';
    }

    if (!RegExp('^[6-9]\\d{9}\$').hasMatch(val)) {
      return 'Enter a valid 10-digit mobile number\n';
    }
    return null;
  }

  // State field(s) for yachtprice widget.
  FocusNode? yachtpriceFocusNode;
  TextEditingController? yachtpriceTextController;
  String? Function(BuildContext, String?)? yachtpriceTextControllerValidator;
  String? _yachtpriceTextControllerValidator(
    BuildContext context,
    String? val,
  ) {
    if (val == null || val.isEmpty) {
      return 'Price per Day (\$) is required';
    }

    if (val.length > 9) {
      return 'Maximum 9 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for yprice03 widget.
  FocusNode? yprice03FocusNode;
  TextEditingController? yprice03TextController;
  String? Function(BuildContext, String?)? yprice03TextControllerValidator;
  String? _yprice03TextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Price per hour for sailing route is required';
    }

    if (val.length > 9) {
      return 'Maximum 9 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // State field(s) for yachttime widget.
  FocusNode? yachttimeFocusNode;
  TextEditingController? yachttimeTextController;
  String? Function(BuildContext, String?)? yachttimeTextControllerValidator;
  String? _yachttimeTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Yacht Timing(ex- 4pm to 8pm) is required';
    }

    return null;
  }

  // State field(s) for yachtday widget.
  FocusNode? yachtdayFocusNode;
  TextEditingController? yachtdayTextController;
  String? Function(BuildContext, String?)? yachtdayTextControllerValidator;
  String? _yachtdayTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Yacht Available Days (ex- Mon-wed) is required';
    }

    return null;
  }

  // State field(s) for yachtcapacity widget.
  FocusNode? yachtcapacityFocusNode;
  TextEditingController? yachtcapacityTextController;
  String? Function(BuildContext, String?)? yachtcapacityTextControllerValidator;
  String? _yachtcapacityTextControllerValidator(
    BuildContext context,
    String? val,
  ) {
    if (val == null || val.isEmpty) {
      return 'Yacht capacity(max no of guest allowed) is required';
    }

    return null;
  }

  // State field(s) for yachtpickuppoint widget.
  FocusNode? yachtpickuppointFocusNode;
  TextEditingController? yachtpickuppointTextController;
  String? Function(BuildContext, String?)?
  yachtpickuppointTextControllerValidator;
  String? _yachtpickuppointTextControllerValidator(
    BuildContext context,
    String? val,
  ) {
    if (val == null || val.isEmpty) {
      return 'pickup point for user for your yacht location is required';
    }

    return null;
  }

  // State field(s) for yachtdesc widget.
  FocusNode? yachtdescFocusNode;
  TextEditingController? yachtdescTextController;
  String? Function(BuildContext, String?)? yachtdescTextControllerValidator;
  String? _yachtdescTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Description is required';
    }

    return null;
  }

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for yachtamen widget.
  FormFieldController<List<String>>? yachtamenValueController;
  List<String>? get yachtamenValues => yachtamenValueController?.value;
  set yachtamenValues(List<String>? v) => yachtamenValueController?.value = v;

  // State field(s) for yachtdisc widget.
  FocusNode? yachtdiscFocusNode;
  TextEditingController? yachtdiscTextController;
  String? Function(BuildContext, String?)? yachtdiscTextControllerValidator;
  String? _yachtdiscTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Discount (%) is required';
    }

    return null;
  }

  // State field(s) for yachtspldisc widget.
  FocusNode? yachtspldiscFocusNode;
  TextEditingController? yachtspldiscTextController;
  String? Function(BuildContext, String?)? yachtspldiscTextControllerValidator;
  String? _yachtspldiscTextControllerValidator(
    BuildContext context,
    String? val,
  ) {
    if (val == null || val.isEmpty) {
      return 'Special Offer Description is required';
    }

    return null;
  }

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  YachtsRecord? uploadedurl;
  bool isDataUploading_uploadDataL78 = false;
  List<FFUploadedFile> uploadedLocalFiles_uploadDataL78 = [];
  List<String> uploadedFileUrls_uploadDataL78 = [];

  @override
  void initState(BuildContext context) {
    yachtnameTextControllerValidator = _yachtnameTextControllerValidator;
    captainameTextControllerValidator = _captainameTextControllerValidator;
    companynameTextControllerValidator = _companynameTextControllerValidator;
    companyNumberTextControllerValidator =
        _companyNumberTextControllerValidator;
    yachtpriceTextControllerValidator = _yachtpriceTextControllerValidator;
    yprice03TextControllerValidator = _yprice03TextControllerValidator;
    yachttimeTextControllerValidator = _yachttimeTextControllerValidator;
    yachtdayTextControllerValidator = _yachtdayTextControllerValidator;
    yachtcapacityTextControllerValidator =
        _yachtcapacityTextControllerValidator;
    yachtpickuppointTextControllerValidator =
        _yachtpickuppointTextControllerValidator;
    yachtdescTextControllerValidator = _yachtdescTextControllerValidator;
    yachtdiscTextControllerValidator = _yachtdiscTextControllerValidator;
    yachtspldiscTextControllerValidator = _yachtspldiscTextControllerValidator;
  }

  @override
  void dispose() {
    yachtnameFocusNode?.dispose();
    yachtnameTextController?.dispose();

    captainameFocusNode?.dispose();
    captainameTextController?.dispose();

    companynameFocusNode?.dispose();
    companynameTextController?.dispose();

    companyNumberFocusNode?.dispose();
    companyNumberTextController?.dispose();

    yachtpriceFocusNode?.dispose();
    yachtpriceTextController?.dispose();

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
