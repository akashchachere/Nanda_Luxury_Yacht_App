import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/modals/no_trip_booked_modal/no_trip_booked_modal_widget.dart';
import '/components/navbars_widget.dart';
import '/components/upcom_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'trips_loged_widget.dart' show TripsLogedWidget;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TripsLogedModel extends FlutterFlowModel<TripsLogedWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for upcom component.
  late UpcomModel upcomModel;
  // Model for NoTripBookedModal component.
  late NoTripBookedModalModel noTripBookedModalModel;
  // Model for navbars component.
  late NavbarsModel navbarsModel;

  @override
  void initState(BuildContext context) {
    upcomModel = createModel(context, () => UpcomModel());
    noTripBookedModalModel = createModel(
      context,
      () => NoTripBookedModalModel(),
    );
    navbarsModel = createModel(context, () => NavbarsModel());
  }

  @override
  void dispose() {
    upcomModel.dispose();
    noTripBookedModalModel.dispose();
    navbarsModel.dispose();
  }
}
