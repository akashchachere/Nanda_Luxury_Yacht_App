import '/components/cat_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'trips_widget.dart' show TripsWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class TripsModel extends FlutterFlowModel<TripsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for cat component.
  late CatModel catModel;

  @override
  void initState(BuildContext context) {
    catModel = createModel(context, () => CatModel());
  }

  @override
  void dispose() {
    catModel.dispose();
  }
}
