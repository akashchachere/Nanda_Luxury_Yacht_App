import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'user_signup_copy_widget.dart' show UserSignupCopyWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UserSignupCopyModel extends FlutterFlowModel<UserSignupCopyWidget> {
  ///  Local state fields for this page.

  String? vrole = 'vendor';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for firstName widget.
  FocusNode? firstNameFocusNode;
  TextEditingController? firstNameTextController;
  String? Function(BuildContext, String?)? firstNameTextControllerValidator;
  String? _firstNameTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'First Name is required';
    }

    if (!RegExp('^[a-zA-Z]{2,}(?: [a-zA-Z]+)*\$').hasMatch(val)) {
      return 'Enter a valid name (minimum 2 letters, alphabets only)\n';
    }
    return null;
  }

  // State field(s) for lastnameField widget.
  FocusNode? lastnameFieldFocusNode;
  TextEditingController? lastnameFieldTextController;
  String? Function(BuildContext, String?)? lastnameFieldTextControllerValidator;
  String? _lastnameFieldTextControllerValidator(
    BuildContext context,
    String? val,
  ) {
    if (val == null || val.isEmpty) {
      return 'Last Name is required';
    }

    if (!RegExp('^[a-zA-Z]{2,}(?: [a-zA-Z]+)*\$').hasMatch(val)) {
      return 'Enter a valid name (minimum 2 letters, alphabets only)\n';
    }
    return null;
  }

  // State field(s) for emailvendor widget.
  FocusNode? emailvendorFocusNode;
  TextEditingController? emailvendorTextController;
  String? Function(BuildContext, String?)? emailvendorTextControllerValidator;
  String? _emailvendorTextControllerValidator(
    BuildContext context,
    String? val,
  ) {
    if (val == null || val.isEmpty) {
      return 'Email is required';
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return 'Please provide valid email';
    }
    return null;
  }

  // State field(s) for passfield widget.
  FocusNode? passfieldFocusNode;
  TextEditingController? passfieldTextController;
  late bool passfieldVisibility;
  String? Function(BuildContext, String?)? passfieldTextControllerValidator;
  String? _passfieldTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Password is required';
    }

    if (!RegExp(
      '^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@\$!%*?&])[A-Za-z\\d@\$!%*?&]{8,}\$',
    ).hasMatch(val)) {
      return 'Password must be at least 8 characters and include uppercase, lowercase, number and special character.\n';
    }
    return null;
  }

  // State field(s) for cnfpass widget.
  FocusNode? cnfpassFocusNode;
  TextEditingController? cnfpassTextController;
  late bool cnfpassVisibility;
  String? Function(BuildContext, String?)? cnfpassTextControllerValidator;
  String? _cnfpassTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'confirm password is required';
    }

    if (!RegExp(
      '^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[@\$!%*?&])[A-Za-z\\d@\$!%*?&]{8,}\$',
    ).hasMatch(val)) {
      return 'Password must be at least 8 characters and include uppercase, lowercase, number and special character.\n';
    }
    return null;
  }

  @override
  void initState(BuildContext context) {
    firstNameTextControllerValidator = _firstNameTextControllerValidator;
    lastnameFieldTextControllerValidator =
        _lastnameFieldTextControllerValidator;
    emailvendorTextControllerValidator = _emailvendorTextControllerValidator;
    passfieldVisibility = false;
    passfieldTextControllerValidator = _passfieldTextControllerValidator;
    cnfpassVisibility = false;
    cnfpassTextControllerValidator = _cnfpassTextControllerValidator;
  }

  @override
  void dispose() {
    firstNameFocusNode?.dispose();
    firstNameTextController?.dispose();

    lastnameFieldFocusNode?.dispose();
    lastnameFieldTextController?.dispose();

    emailvendorFocusNode?.dispose();
    emailvendorTextController?.dispose();

    passfieldFocusNode?.dispose();
    passfieldTextController?.dispose();

    cnfpassFocusNode?.dispose();
    cnfpassTextController?.dispose();
  }
}
