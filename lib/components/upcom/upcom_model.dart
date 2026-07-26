import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/razorpay/razorpay_payment_sheet.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'upcom_widget.dart' show UpcomWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UpcomModel extends FlutterFlowModel<UpcomWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Razorpay Payment] action in Button widget.
  String? razorpayPaymentId;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
