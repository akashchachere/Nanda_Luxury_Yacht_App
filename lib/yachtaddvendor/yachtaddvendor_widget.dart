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
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'yachtaddvendor_model.dart';
export 'yachtaddvendor_model.dart';

class YachtaddvendorWidget extends StatefulWidget {
  const YachtaddvendorWidget({super.key});

  static String routeName = 'yachtaddvendor';
  static String routePath = '/yachtaddvendor';

  @override
  State<YachtaddvendorWidget> createState() => _YachtaddvendorWidgetState();
}

class _YachtaddvendorWidgetState extends State<YachtaddvendorWidget> {
  late YachtaddvendorModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => YachtaddvendorModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await showDialog(
        context: context,
        builder: (alertDialogContext) {
          return AlertDialog(
            title: Text('Yacht Price Instruction'),
            content: Text('Platform Cut is 20% so add price accordingly'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(alertDialogContext),
                child: Text('Ok'),
              ),
            ],
          );
        },
      );
    });

    _model.yachtnameTextController ??= TextEditingController();
    _model.yachtnameFocusNode ??= FocusNode();

    _model.captainameTextController ??= TextEditingController();
    _model.captainameFocusNode ??= FocusNode();

    _model.companynameTextController ??= TextEditingController();
    _model.companynameFocusNode ??= FocusNode();

    _model.companyNumberTextController ??= TextEditingController();
    _model.companyNumberFocusNode ??= FocusNode();

    _model.yachtpriceTextController ??= TextEditingController();
    _model.yachtpriceFocusNode ??= FocusNode();

    _model.yprice03TextController ??= TextEditingController();
    _model.yprice03FocusNode ??= FocusNode();

    _model.yachttimeTextController ??= TextEditingController();
    _model.yachttimeFocusNode ??= FocusNode();

    _model.yachtdayTextController ??= TextEditingController();
    _model.yachtdayFocusNode ??= FocusNode();

    _model.yachtcapacityTextController ??= TextEditingController();
    _model.yachtcapacityFocusNode ??= FocusNode();

    _model.yachtpickuppointTextController ??= TextEditingController();
    _model.yachtpickuppointFocusNode ??= FocusNode();

    _model.yachtdescTextController ??= TextEditingController();
    _model.yachtdescFocusNode ??= FocusNode();

    _model.yachtdiscTextController ??= TextEditingController();
    _model.yachtdiscFocusNode ??= FocusNode();

    _model.yachtspldiscTextController ??= TextEditingController();
    _model.yachtspldiscFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 20,
            borderWidth: 1,
            buttonSize: 40,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 24,
            ),
            onPressed: () async {
              context.pushNamed(VendordashboardWidget.routeName);
            },
          ),
          title: Text(
            'Add New Yacht',
            style: FlutterFlowTheme.of(
              context,
            ).titleLarge.override(fontFamily: 'SFPRO', letterSpacing: 0.0),
          ),
          actions: [],
          centerTitle: false,
          elevation: 0,
        ),
        body: SafeArea(
          top: true,
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16, 0, 16, 24),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Form(
                        key: _model.formKey,
                        autovalidateMode: AutovalidateMode.always,
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.all(16),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(
                                    context,
                                  ).secondaryBackground,
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4,
                                      color: Color(0x1A000000),
                                      offset: Offset(0.0, 2),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Yacht Information',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.yachtnameTextController,
                                        focusNode: _model.yachtnameFocusNode,
                                        autofocus: false,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Yacht Name',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          errorStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodyMedium.override(
                                                fontFamily: 'SFPRO',
                                                color: FlutterFlowTheme.of(
                                                  context,
                                                ).error,
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .yachtnameTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction((
                                              oldValue,
                                              newValue,
                                            ) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                      TextCapitalization.words,
                                                    ),
                                              );
                                            }),
                                        ],
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.captainameTextController,
                                        focusNode: _model.captainameFocusNode,
                                        autofocus: false,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Captain Name',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .captainameTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction((
                                              oldValue,
                                              newValue,
                                            ) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                      TextCapitalization.words,
                                                    ),
                                              );
                                            }),
                                        ],
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.companynameTextController,
                                        focusNode: _model.companynameFocusNode,
                                        autofocus: false,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Company Name',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .companynameTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction((
                                              oldValue,
                                              newValue,
                                            ) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                      TextCapitalization.words,
                                                    ),
                                              );
                                            }),
                                        ],
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.companyNumberTextController,
                                        focusNode:
                                            _model.companyNumberFocusNode,
                                        autofocus: false,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText:
                                              'Company Number for User Contact ',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .companyNumberTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction((
                                              oldValue,
                                              newValue,
                                            ) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                      TextCapitalization.words,
                                                    ),
                                              );
                                            }),
                                        ],
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.yachtpriceTextController,
                                        focusNode: _model.yachtpriceFocusNode,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Price per Day (Full Day)',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        keyboardType: TextInputType.number,
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .yachtpriceTextControllerValidator
                                            .asValidator(context),
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.yprice03TextController,
                                        focusNode: _model.yprice03FocusNode,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText:
                                              'Price per hour for sailing route',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        keyboardType: TextInputType.number,
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .yprice03TextControllerValidator
                                            .asValidator(context),
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.yachttimeTextController,
                                        focusNode: _model.yachttimeFocusNode,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText:
                                              'Yacht Timing(ex- 4pm to 8pm)',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .yachttimeTextControllerValidator
                                            .asValidator(context),
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.yachtdayTextController,
                                        focusNode: _model.yachtdayFocusNode,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText:
                                              'Yacht Available Days (ex- Mon-wed)',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .yachtdayTextControllerValidator
                                            .asValidator(context),
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.yachtcapacityTextController,
                                        focusNode:
                                            _model.yachtcapacityFocusNode,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText:
                                              'Yacht capacity(max no of guest allowed)',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        keyboardType: TextInputType.number,
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .yachtcapacityTextControllerValidator
                                            .asValidator(context),
                                      ),
                                      TextFormField(
                                        controller: _model
                                            .yachtpickuppointTextController,
                                        focusNode:
                                            _model.yachtpickuppointFocusNode,
                                        autofocus: false,
                                        textInputAction: TextInputAction.next,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText:
                                              'pickup point for user for your yacht location',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .yachtpickuppointTextControllerValidator
                                            .asValidator(context),
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.yachtdescTextController,
                                        focusNode: _model.yachtdescFocusNode,
                                        autofocus: false,
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                        textInputAction: TextInputAction.done,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: 'Description',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                          contentPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                12,
                                                16,
                                                12,
                                                16,
                                              ),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        maxLines: 5,
                                        minLines: 3,
                                        keyboardType: TextInputType.multiline,
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .yachtdescTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction((
                                              oldValue,
                                              newValue,
                                            ) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                      TextCapitalization
                                                          .sentences,
                                                    ),
                                              );
                                            }),
                                        ],
                                      ),
                                    ].divide(SizedBox(height: 16)),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(16),
                              child: Container(
                                width: 500,
                                height: 70,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(
                                    context,
                                  ).secondaryBackground,
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4,
                                      color: Color(0x1A000000),
                                      offset: Offset(0.0, 2),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Stack(
                                  children: [
                                    Align(
                                      alignment: AlignmentDirectional(
                                        -0.97,
                                        0.37,
                                      ),
                                      child: FlutterFlowDropDown<String>(
                                        controller:
                                            _model.dropDownValueController ??=
                                                FormFieldController<String>(
                                                  null,
                                                ),
                                        options: ['Bombay', 'Goa'],
                                        onChanged: (val) => safeSetState(
                                          () => _model.dropDownValue = val,
                                        ),
                                        width: 700,
                                        height: 40,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        hintText: 'Select city...',
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryText,
                                          size: 24,
                                        ),
                                        fillColor: FlutterFlowTheme.of(
                                          context,
                                        ).secondaryBackground,
                                        elevation: 2,
                                        borderColor: Colors.transparent,
                                        borderWidth: 0,
                                        borderRadius: 8,
                                        margin: EdgeInsetsDirectional.fromSTEB(
                                          12,
                                          0,
                                          12,
                                          0,
                                        ),
                                        hidesUnderline: true,
                                        isOverButton: false,
                                        isSearchable: false,
                                        isMultiSelect: false,
                                      ),
                                    ),
                                    Align(
                                      alignment: AlignmentDirectional(
                                        -0.13,
                                        -0.93,
                                      ),
                                      child: Text(
                                        'Select Yacht City',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (_model.dropDownValue == _model.ybomb)
                              Padding(
                                padding: EdgeInsets.all(16),
                                child: Container(
                                  width: 500,
                                  height: 190,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(
                                      context,
                                    ).secondaryBackground,
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 4,
                                        color: Color(0x1A000000),
                                        offset: Offset(0.0, 2),
                                      ),
                                    ],
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Stack(
                                    children: [
                                      Align(
                                        alignment: AlignmentDirectional(
                                          -0.13,
                                          -0.93,
                                        ),
                                        child: Text(
                                          'Select Yacht Route',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                      ),
                                      Align(
                                        alignment: AlignmentDirectional(
                                          0.2,
                                          0.79,
                                        ),
                                        child: Builder(
                                          builder: (context) =>
                                              FlutterFlowChoiceChips(
                                                options: [
                                                  ChipData(
                                                    'Sailing',
                                                    Icons.opacity,
                                                  ),
                                                  ChipData(
                                                    'Mumbai to Elephanta',
                                                    Icons.directions_boat_sharp,
                                                  ),
                                                  ChipData(
                                                    'Mumbai to Mandwa',
                                                    Icons.nat,
                                                  ),
                                                  ChipData(
                                                    'Elephanta to Mumbai',
                                                    FontAwesomeIcons.route,
                                                  ),
                                                  ChipData(
                                                    'Mandwa to Mumbai',
                                                    Icons.waves_sharp,
                                                  ),
                                                ],
                                                onChanged: (val) async {
                                                  safeSetState(
                                                    () =>
                                                        _model.choiceChipsValue =
                                                            val?.firstOrNull,
                                                  );
                                                  FFAppState().tempRouteName =
                                                      _model.choiceChipsValue!;
                                                  safeSetState(() {});
                                                  await showDialog(
                                                    context: context,
                                                    builder: (dialogContext) {
                                                      return Dialog(
                                                        elevation: 0,
                                                        insetPadding:
                                                            EdgeInsets.zero,
                                                        backgroundColor:
                                                            Colors.transparent,
                                                        alignment:
                                                            AlignmentDirectional(
                                                              0,
                                                              0,
                                                            ).resolve(
                                                              Directionality.of(
                                                                context,
                                                              ),
                                                            ),
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            FocusScope.of(
                                                              dialogContext,
                                                            ).unfocus();
                                                            FocusManager
                                                                .instance
                                                                .primaryFocus
                                                                ?.unfocus();
                                                          },
                                                          child:
                                                              RoutecompWidget(
                                                                tempRoutePrice:
                                                                    0.0,
                                                              ),
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },
                                                selectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).primary,
                                                  textStyle:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).bodyMedium.override(
                                                        fontFamily: 'SFPRO',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                              context,
                                                            ).info,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  iconColor:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).info,
                                                  iconSize: 16,
                                                  elevation: 0,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                unselectedChipStyle: ChipStyle(
                                                  backgroundColor:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).secondaryBackground,
                                                  textStyle:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).bodyMedium.override(
                                                        fontFamily: 'SFPRO',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                              context,
                                                            ).secondaryText,
                                                        letterSpacing: 0.0,
                                                      ),
                                                  iconColor:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).secondaryText,
                                                  iconSize: 16,
                                                  elevation: 0,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                chipSpacing: 8,
                                                rowSpacing: 8,
                                                multiselect: false,
                                                alignment: WrapAlignment.start,
                                                controller:
                                                    _model.choiceChipsValueController ??=
                                                        FormFieldController<
                                                          List<String>
                                                        >([]),
                                                wrapped: true,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            Padding(
                              padding: EdgeInsets.all(16),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(
                                    context,
                                  ).secondaryBackground,
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4,
                                      color: Color(0x1A000000),
                                      offset: Offset(0.0, 2),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Amenities',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      FlutterFlowCheckboxGroup(
                                        options: [
                                          'Jacuzzi',
                                          'Jet Ski',
                                          'WiFi',
                                          'Air Conditioning',
                                          'Gym',
                                          'BBQ',
                                          'Water Toys',
                                          'Stabilizers',
                                          'Satellite TV',
                                        ],
                                        onChanged: (val) => safeSetState(
                                          () => _model.yachtamenValues = val,
                                        ),
                                        controller:
                                            _model.yachtamenValueController ??=
                                                FormFieldController<
                                                  List<String>
                                                >(List.from([''] ?? [])),
                                        activeColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        checkColor: FlutterFlowTheme.of(
                                          context,
                                        ).secondaryBackground,
                                        checkboxBorderColor:
                                            FlutterFlowTheme.of(
                                              context,
                                            ).alternate,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        initialized:
                                            _model.yachtamenValues != null,
                                      ),
                                    ].divide(SizedBox(height: 16)),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(16),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(
                                    context,
                                  ).secondaryBackground,
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 4,
                                      color: Color(0x1A000000),
                                      offset: Offset(0.0, 2),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Special Offers & Discounts',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: TextFormField(
                                              controller: _model
                                                  .yachtdiscTextController,
                                              focusNode:
                                                  _model.yachtdiscFocusNode,
                                              autofocus: false,
                                              textInputAction:
                                                  TextInputAction.next,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                labelText: 'Discount (%)',
                                                labelStyle:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      fontFamily: 'SFPRO',
                                                      letterSpacing: 0.0,
                                                    ),
                                                enabledBorder:
                                                    OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                              context,
                                                            ).alternate,
                                                        width: 1,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                    ),
                                                focusedBorder:
                                                    OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                              context,
                                                            ).primary,
                                                        width: 1,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                    ),
                                                errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: FlutterFlowTheme.of(
                                                      context,
                                                    ).error,
                                                    width: 1,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                focusedErrorBorder:
                                                    OutlineInputBorder(
                                                      borderSide: BorderSide(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                              context,
                                                            ).error,
                                                        width: 1,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                    ),
                                                filled: true,
                                                fillColor: FlutterFlowTheme.of(
                                                  context,
                                                ).secondaryBackground,
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    letterSpacing: 0.0,
                                                  ),
                                              keyboardType:
                                                  TextInputType.number,
                                              cursorColor: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              validator: _model
                                                  .yachtdiscTextControllerValidator
                                                  .asValidator(context),
                                            ),
                                          ),
                                        ].divide(SizedBox(width: 12)),
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.yachtspldiscTextController,
                                        focusNode: _model.yachtspldiscFocusNode,
                                        autofocus: false,
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                        textInputAction: TextInputAction.done,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText:
                                              'Special Offer Description',
                                          labelStyle:
                                              FlutterFlowTheme.of(
                                                context,
                                              ).bodySmall.override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                              ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).alternate,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primary,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).error,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).error,
                                                  width: 1,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                          filled: true,
                                          fillColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                          contentPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                12,
                                                16,
                                                12,
                                                16,
                                              ),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        maxLines: 3,
                                        minLines: 2,
                                        keyboardType: TextInputType.multiline,
                                        cursorColor: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        validator: _model
                                            .yachtspldiscTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction((
                                              oldValue,
                                              newValue,
                                            ) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                      TextCapitalization
                                                          .sentences,
                                                    ),
                                              );
                                            }),
                                        ],
                                      ),
                                    ].divide(SizedBox(height: 16)),
                                  ),
                                ),
                              ),
                            ),
                            FFButtonWidget(
                              onPressed: () async {
                                var yachtsRecordReference = YachtsRecord
                                    .collection
                                    .doc();
                                await yachtsRecordReference.set({
                                  ...createYachtsRecordData(
                                    yname: _model.yachtnameTextController.text,
                                    yprice: int.tryParse(
                                      _model.yachtpriceTextController.text,
                                    ),
                                    ydesc: _model.yachtdescTextController.text,
                                    ydisc: int.tryParse(
                                      _model.yachtdiscTextController.text,
                                    ),
                                    sdesc:
                                        _model.yachtspldiscTextController.text,
                                    vendorid: currentUserUid,
                                    yloc: _model.dropDownValue,
                                    ytime: _model.yachttimeTextController.text,
                                    yda: _model.yachtdayTextController.text,
                                    cname: _model.captainameTextController.text,
                                    vendorRef: currentUserReference,
                                    ypick: _model
                                        .yachtpickuppointTextController
                                        .text,
                                    comp: _model.companynameTextController.text,
                                    ycap: int.tryParse(
                                      _model.yachtcapacityTextController.text,
                                    ),
                                    perhour: int.tryParse(
                                      _model.yprice03TextController.text,
                                    ),
                                    cnum: int.tryParse(
                                      _model.companyNumberTextController.text,
                                    ),
                                    tempPrice: 0.0,
                                  ),
                                  ...mapToFirestore({
                                    'yamen': [
                                      _model.yachtamenValues?.length
                                          ?.toString(),
                                    ],
                                    'ok': _model.uploadedFileUrls_uploadDataL78,
                                    'route': _model.selectedItem,
                                    'routess': getRoutePriceListFirestoreData(
                                      FFAppState().selectedRoute,
                                    ),
                                    'routeNames': FFAppState().routeNames,
                                  }),
                                });
                                _model.uploadedurl =
                                    YachtsRecord.getDocumentFromData({
                                      ...createYachtsRecordData(
                                        yname:
                                            _model.yachtnameTextController.text,
                                        yprice: int.tryParse(
                                          _model.yachtpriceTextController.text,
                                        ),
                                        ydesc:
                                            _model.yachtdescTextController.text,
                                        ydisc: int.tryParse(
                                          _model.yachtdiscTextController.text,
                                        ),
                                        sdesc: _model
                                            .yachtspldiscTextController
                                            .text,
                                        vendorid: currentUserUid,
                                        yloc: _model.dropDownValue,
                                        ytime:
                                            _model.yachttimeTextController.text,
                                        yda: _model.yachtdayTextController.text,
                                        cname: _model
                                            .captainameTextController
                                            .text,
                                        vendorRef: currentUserReference,
                                        ypick: _model
                                            .yachtpickuppointTextController
                                            .text,
                                        comp: _model
                                            .companynameTextController
                                            .text,
                                        ycap: int.tryParse(
                                          _model
                                              .yachtcapacityTextController
                                              .text,
                                        ),
                                        perhour: int.tryParse(
                                          _model.yprice03TextController.text,
                                        ),
                                        cnum: int.tryParse(
                                          _model
                                              .companyNumberTextController
                                              .text,
                                        ),
                                        tempPrice: 0.0,
                                      ),
                                      ...mapToFirestore({
                                        'yamen': [
                                          _model.yachtamenValues?.length
                                              ?.toString(),
                                        ],
                                        'ok': _model
                                            .uploadedFileUrls_uploadDataL78,
                                        'route': _model.selectedItem,
                                        'routess':
                                            getRoutePriceListFirestoreData(
                                              FFAppState().selectedRoute,
                                            ),
                                        'routeNames': FFAppState().routeNames,
                                      }),
                                    }, yachtsRecordReference);
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      content: Text('Yacht added Successfully'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(alertDialogContext),
                                          child: Text('Ok'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                                context.safePop();

                                safeSetState(() {});
                              },
                              text: 'Add Yacht',
                              options: FFButtonOptions(
                                width: double.infinity,
                                height: 50,
                                padding: EdgeInsets.all(8),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0,
                                  0,
                                  0,
                                  0,
                                ),
                                color: FlutterFlowTheme.of(context).primary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      fontFamily: 'SFPRO',
                                      color: FlutterFlowTheme.of(
                                        context,
                                      ).secondaryBackground,
                                      letterSpacing: 0.0,
                                    ),
                                elevation: 3,
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).primary,
                                  width: 1,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            Text(
                              'Click Below to upload yachts images',
                              style: FlutterFlowTheme.of(context).bodyMedium
                                  .override(
                                    fontFamily: 'SFPRO',
                                    letterSpacing: 0.0,
                                  ),
                            ),
                            FlutterFlowIconButton(
                              borderRadius: 8,
                              buttonSize: 40,
                              fillColor: FlutterFlowTheme.of(context).primary,
                              icon: Icon(
                                Icons.upload_file_sharp,
                                color: Colors.white,
                                size: 24,
                              ),
                              onPressed: () async {
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return AlertDialog(
                                      title: Text('Uploading Yacht Images'),
                                      content: Text('Maximum 6 images allowed'),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(alertDialogContext),
                                          child: Text('Ok'),
                                        ),
                                      ],
                                    );
                                  },
                                );
                                final selectedMedia = await selectMedia(
                                  maxWidth: 200.00,
                                  maxHeight: 200.00,
                                  mediaSource: MediaSource.photoGallery,
                                  multiImage: true,
                                );
                                if (selectedMedia != null &&
                                    selectedMedia.every(
                                      (m) => validateFileFormat(
                                        m.storagePath,
                                        context,
                                      ),
                                    )) {
                                  safeSetState(
                                    () => _model.isDataUploading_uploadDataL78 =
                                        true,
                                  );
                                  var selectedUploadedFiles =
                                      <FFUploadedFile>[];

                                  var downloadUrls = <String>[];
                                  try {
                                    showUploadMessage(
                                      context,
                                      'Uploading your file, please wait…',
                                      showLoading: true,
                                    );
                                    selectedUploadedFiles = selectedMedia
                                        .map(
                                          (m) => FFUploadedFile(
                                            name: m.storagePath.split('/').last,
                                            bytes: m.bytes,
                                            height: m.dimensions?.height,
                                            width: m.dimensions?.width,
                                            blurHash: m.blurHash,
                                            originalFilename:
                                                m.originalFilename,
                                          ),
                                        )
                                        .toList();

                                    downloadUrls =
                                        (await Future.wait(
                                              selectedMedia.map(
                                                (m) async => await uploadData(
                                                  m.storagePath,
                                                  m.bytes,
                                                ),
                                              ),
                                            ))
                                            .where((u) => u != null)
                                            .map((u) => u!)
                                            .toList();
                                  } finally {
                                    ScaffoldMessenger.of(
                                      context,
                                    ).hideCurrentSnackBar();
                                    _model.isDataUploading_uploadDataL78 =
                                        false;
                                  }
                                  if (selectedUploadedFiles.length ==
                                          selectedMedia.length &&
                                      downloadUrls.length ==
                                          selectedMedia.length) {
                                    safeSetState(() {
                                      _model.uploadedLocalFiles_uploadDataL78 =
                                          selectedUploadedFiles;
                                      _model.uploadedFileUrls_uploadDataL78 =
                                          downloadUrls;
                                    });
                                    showUploadMessage(
                                      context,
                                      'Your file has been uploaded successfully.',
                                    );
                                  } else {
                                    safeSetState(() {});
                                    showUploadMessage(
                                      context,
                                      'Upload failed. Please try again.',
                                    );
                                    return;
                                  }
                                }

                                _model.showPreview = !_model.showPreview;
                                safeSetState(() {});
                              },
                            ),
                            if (_model.showPreview == true)
                              Container(
                                width: 300,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(
                                    context,
                                  ).secondaryBackground,
                                ),
                                child: Builder(
                                  builder: (context) {
                                    final huh = _model
                                        .uploadedFileUrls_uploadDataL78
                                        .toList()
                                        .take(4)
                                        .toList();

                                    return ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.horizontal,
                                      itemCount: huh.length,
                                      itemBuilder: (context, huhIndex) {
                                        final huhItem = huh[huhIndex];
                                        return Container(
                                          width: 400,
                                          height: 100,
                                          child: Stack(
                                            children: [
                                              Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      20,
                                                      0,
                                                      0,
                                                      0,
                                                    ),
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  child: Image.network(
                                                    huhItem,
                                                    width: 100,
                                                    height: 200,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                              ),
                          ].divide(SizedBox(height: 20)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
