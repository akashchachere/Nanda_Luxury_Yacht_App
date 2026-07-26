import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'routecomp_model.dart';
export 'routecomp_model.dart';

/// Create an Alert Dialog component for a FlutterFlow app.
///
/// Dialog content should include:
/// 1. A title text saying: "Enter price for this yacht route"
/// 2. A numeric TextField for entering price
///    - Keyboard type: Number
///    - Hint text: "Enter route price"
/// 3. Two action buttons at the bottom:
///    - Confirm button with label "Add Route"
///    - Cancel button with label "Cancel"
///
/// Design requirements:
/// - Clean and minimal UI
/// - Proper spacing between elements
/// - Rounded corners for dialog
/// - TextField should be clearly visible
/// - Buttons aligned horizontally at the bottom
/// - Confirm button should look primary
/// - Cancel button should look secondary
///
/// Do not add any backend logic or database connections.
/// Only generate UI components suitable for FlutterFlow.
class RoutecompWidget extends StatefulWidget {
  const RoutecompWidget({super.key, required this.tempRoutePrice});

  final double? tempRoutePrice;

  @override
  State<RoutecompWidget> createState() => _RoutecompWidgetState();
}

class _RoutecompWidgetState extends State<RoutecompWidget> {
  late RoutecompModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RoutecompModel());

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(24, 24, 24, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 500,
            height: 400,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  'Enter price for this yacht route',
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'SFPRO',
                    color: FlutterFlowTheme.of(context).primary,
                    letterSpacing: 0.0,
                  ),
                ),
                Container(
                  width: 200,
                  child: TextFormField(
                    controller: _model.textController,
                    focusNode: _model.textFieldFocusNode,
                    onChanged: (_) => EasyDebounce.debounce(
                      '_model.textController',
                      Duration(milliseconds: 2000),
                      () async {
                        FFAppState().tempRoutePrice = double.parse(
                          _model.textController.text,
                        );
                        safeSetState(() {});
                      },
                    ),
                    autofocus: false,
                    textInputAction: TextInputAction.done,
                    obscureText: false,
                    decoration: InputDecoration(
                      hintText: 'Enter route price',
                      hintStyle: FlutterFlowTheme.of(context).bodyMedium
                          .override(fontFamily: 'SFPRO', letterSpacing: 0.0),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).alternate,
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0x00000000),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0x00000000),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0x00000000),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      filled: true,
                      fillColor: FlutterFlowTheme.of(context).primaryBackground,
                    ),
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'SFPRO',
                      letterSpacing: 0.0,
                    ),
                    minLines: 1,
                    keyboardType: TextInputType.number,
                    validator: _model.textControllerValidator.asValidator(
                      context,
                    ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(20, 0, 0, 50),
                      child: FFButtonWidget(
                        onPressed: () async {
                          context.safePop();
                        },
                        text: 'Cancel',
                        options: FFButtonOptions(
                          width: 90,
                          height: 44,
                          padding: EdgeInsets.all(8),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                            0,
                            0,
                            0,
                            0,
                          ),
                          color: FlutterFlowTheme.of(
                            context,
                          ).secondaryBackground,
                          textStyle: FlutterFlowTheme.of(context).titleSmall
                              .override(
                                fontFamily: 'SFPRO',
                                color: FlutterFlowTheme.of(
                                  context,
                                ).secondaryText,
                                letterSpacing: 0.0,
                              ),
                          elevation: 0,
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).alternate,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                    if (_model.textController.text != null &&
                        _model.textController.text != '')
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(20, 0, 0, 50),
                        child: FFButtonWidget(
                          onPressed: () async {
                            FFAppState().addToSelectedRoute(
                              RoutePriceStruct(
                                route: FFAppState().tempRouteName,
                                price: double.tryParse(
                                  _model.textController.text,
                                ),
                              ),
                            );
                            FFAppState().addToRouteNames(
                              FFAppState().tempRouteName,
                            );
                            safeSetState(() {});
                            context.safePop();
                          },
                          text: 'Add Route',
                          options: FFButtonOptions(
                            width: 90,
                            height: 44,
                            padding: EdgeInsets.all(8),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0,
                              0,
                              0,
                              0,
                            ),
                            color: FlutterFlowTheme.of(context).primary,
                            textStyle: FlutterFlowTheme.of(context).titleSmall
                                .override(
                                  fontFamily: 'SFPRO',
                                  color: FlutterFlowTheme.of(context).info,
                                  letterSpacing: 0.0,
                                ),
                            elevation: 0,
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ].divide(SizedBox(height: 20)),
      ),
    );
  }
}
