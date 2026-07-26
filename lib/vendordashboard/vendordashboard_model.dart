import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/bookingmodal_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_toggle_icon.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'vendordashboard_widget.dart' show VendordashboardWidget;
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';

class VendordashboardModel extends FlutterFlowModel<VendordashboardWidget> {
  ///  Local state fields for this page.

  int? dif;

  int? fdif;

  double? te;

  bool stopRinging = false;

  ///  State fields for stateful widgets in this page.

  List<BookRecord>? vendordashboardPreviousSnapshot;
  // Stores action output result for [Firestore Query - Query a collection] action in vendordashboard widget.
  List<BookRecord>? bookList;
  AudioPlayer? soundPlayer;
  List<BookRecord>? listViewPreviousSnapshot;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
