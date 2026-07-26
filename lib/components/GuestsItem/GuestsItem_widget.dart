import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'guests_item_model.dart';
export 'guests_item_model.dart';

class GuestsItemWidget extends StatefulWidget {
  const GuestsItemWidget({super.key, this.title, this.description});

  final String? title;
  final String? description;

  @override
  State<GuestsItemWidget> createState() => _GuestsItemWidgetState();
}

class _GuestsItemWidgetState extends State<GuestsItemWidget> {
  late GuestsItemModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GuestsItemModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: Text(
                        widget!.title!,
                        maxLines: 1,
                        style: FlutterFlowTheme.of(context).titleSmall.override(
                          fontFamily: 'SFPRO',
                          letterSpacing: 0.0,
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: Text(
                        widget!.description!,
                        maxLines: 1,
                        style: FlutterFlowTheme.of(context).bodyLarge.override(
                          fontFamily: 'SFPRO',
                          color: FlutterFlowTheme.of(context).secondaryText,
                          letterSpacing: 0.0,
                        ),
                      ),
                    ),
                  ],
                ),
              ].divide(SizedBox(height: 4)),
            ),
          ),
          Container(
            width: 150,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              borderRadius: BorderRadius.circular(8),
              shape: BoxShape.rectangle,
              border: Border.all(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                width: 0,
              ),
            ),
            child: FlutterFlowCountController(
              decrementIconBuilder: (enabled) => Icon(
                Icons.do_disturb_on_outlined,
                color: enabled
                    ? FlutterFlowTheme.of(context).neutral05
                    : FlutterFlowTheme.of(context).alternate,
                size: 30,
              ),
              incrementIconBuilder: (enabled) => Icon(
                Icons.add_circle_outline,
                color: enabled
                    ? FlutterFlowTheme.of(context).secondaryText
                    : FlutterFlowTheme.of(context).alternate,
                size: 30,
              ),
              countBuilder: (count) => Text(
                count.toString(),
                style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'SFPRO',
                  color: FlutterFlowTheme.of(context).secondaryText,
                  letterSpacing: 0.0,
                ),
              ),
              count: _model.countControllerValue ??= 0,
              updateCount: (count) =>
                  safeSetState(() => _model.countControllerValue = count),
              stepSize: 1,
            ),
          ),
        ],
      ),
    );
  }
}
