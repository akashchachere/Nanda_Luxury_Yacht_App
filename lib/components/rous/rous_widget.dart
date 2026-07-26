import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'rous_model.dart';
export 'rous_model.dart';

/// Create a component for displaying a yacht route option.
///
/// Component should contain:
/// - A container with rounded corners
/// - Route name text on the left
/// - Price text on the right prefixed with ₹
/// - Clean, minimal design suitable for a booking app
///
/// Component Inputs:
/// - routeName (String)
/// - price (Double)
///
/// Optional:
/// - Add a subtle border or background highlight for selection state
class RousWidget extends StatefulWidget {
  const RousWidget({super.key, this.rpr, this.rpices, this.isSelect});

  final String? rpr;
  final double? rpices;
  final bool? isSelect;

  @override
  State<RousWidget> createState() => _RousWidgetState();
}

class _RousWidgetState extends State<RousWidget> {
  late RousModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RousModel());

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
      decoration: BoxDecoration(),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 16),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: widget!.isSelect == true
                ? FlutterFlowTheme.of(context).secondary
                : FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: FlutterFlowTheme.of(context).alternate,
              width: 1,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  valueOrDefault<String>(widget!.rpr, 'route'),
                  style: FlutterFlowTheme.of(context).bodyLarge.override(
                    fontFamily: 'SFPRO',
                    color: FlutterFlowTheme.of(context).primary,
                    letterSpacing: 0.0,
                  ),
                ),
                Text(
                  '₹${valueOrDefault<String>(widget!.rpices?.toString(), 'cost')}',
                  style: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'SFPRO',
                    color: FlutterFlowTheme.of(context).primary,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
