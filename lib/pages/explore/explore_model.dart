import '/backend/backend.dart';
import '/components/cat_widget.dart';
import '/components/head_widget.dart';
import '/components/navbars_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'explore_widget.dart' show ExploreWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ExploreModel extends FlutterFlowModel<ExploreWidget> {
  ///  Local state fields for this page.

  bool mapView = false;

  int? goa = 2;

  int? bombay = 3;

  String? ssgoa = 'Goa';

  String? ssbombay = 'Bombay';

  String selectedRouteFilter = 'All';

  ///  State fields for stateful widgets in this page.

  // Model for head component.
  late HeadModel headModel;
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for cat component.
  late CatModel catModel;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Model for navbars component.
  late NavbarsModel navbarsModel;

  @override
  void initState(BuildContext context) {
    headModel = createModel(context, () => HeadModel());
    catModel = createModel(context, () => CatModel());
    navbarsModel = createModel(context, () => NavbarsModel());
  }

  @override
  void dispose() {
    headModel.dispose();
    tabBarController?.dispose();
    catModel.dispose();
    navbarsModel.dispose();
  }
}
