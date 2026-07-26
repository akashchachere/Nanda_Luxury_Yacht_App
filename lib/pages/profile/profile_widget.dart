import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/profile_setting_items/profile_setting_items_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/permissions_util.dart';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'profile_model.dart';
export 'profile_model.dart';

class ProfileWidget extends StatefulWidget {
  const ProfileWidget({super.key});

  static String routeName = 'Profile';
  static String routePath = '/profile';

  @override
  State<ProfileWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfileWidget> {
  late ProfileModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileModel());

    _model.lnamefiTextController ??= TextEditingController();
    _model.lnamefiFocusNode ??= FocusNode();

    _model.phonefiTextController ??= TextEditingController();
    _model.phonefiFocusNode ??= FocusNode();

    _model.fnamefiTextController ??= TextEditingController();
    _model.fnamefiFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  child: Stack(
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      24,
                                      0,
                                      24,
                                      0,
                                    ),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(
                                          context,
                                        ).secondaryBackground,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              'Profile',
                                              maxLines: 1,
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).displayMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    letterSpacing: 0.0,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      24,
                                      0,
                                      24,
                                      0,
                                    ),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(
                                          context,
                                        ).secondaryBackground,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Flexible(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.end,
                                              children: [
                                                Icon(
                                                  Icons.person_4,
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).primaryText,
                                                  size: 44,
                                                ),
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          16,
                                                          0,
                                                          0,
                                                          0,
                                                        ),
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Expanded(
                                                              child: AuthUserStreamWidget(
                                                                builder: (context) => Text(
                                                                  valueOrDefault(
                                                                    currentUserDocument
                                                                        ?.firstName,
                                                                    '',
                                                                  ),
                                                                  style: FlutterFlowTheme.of(context)
                                                                      .titleMedium
                                                                      .override(
                                                                        fontFamily:
                                                                            'SFPRO',
                                                                        letterSpacing:
                                                                            0.0,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Expanded(
                                                              child: Text(
                                                                'Show profile',
                                                                style: FlutterFlowTheme.of(context)
                                                                    .labelMedium
                                                                    .override(
                                                                      fontFamily:
                                                                          'SFPRO',
                                                                      color: FlutterFlowTheme.of(
                                                                        context,
                                                                      ).secondaryText,
                                                                      letterSpacing:
                                                                          0.0,
                                                                    ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ].divide(SizedBox(height: 8)),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      24,
                                      0,
                                      24,
                                      0,
                                    ),
                                    child: Container(
                                      height: 300,
                                      decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 20,
                                              color: Color(0x33000000),
                                              offset: Offset(0.0, 10),
                                              spreadRadius: 4,
                                            ),
                                          ],
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: FlutterFlowTheme.of(
                                              context,
                                            ).neutral05,
                                          ),
                                        ),
                                        child: Stack(
                                          children: [
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    275,
                                                    0,
                                                    0,
                                                    0,
                                                  ),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(0),
                                                child: Image.asset(
                                                  'assets/images/shilp.png',
                                                  width: 100,
                                                  height: 40,
                                                  fit: BoxFit.contain,
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                -0.14,
                                                -0.91,
                                              ),
                                              child: Text(
                                                'Edit Profile',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      fontSize: 14,
                                                      letterSpacing: 0.0,
                                                    ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                -0.87,
                                                -1.26,
                                              ),
                                              child: Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      7,
                                                      50,
                                                      0,
                                                      0,
                                                    ),
                                                child: Text(
                                                  'First Name - ',
                                                  style:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).bodyMedium.override(
                                                        fontFamily: 'SFPRO',
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                -0.87,
                                                -1.26,
                                              ),
                                              child: Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      19,
                                                      120,
                                                      170,
                                                      0,
                                                    ),
                                                child: Text(
                                                  'Phone - ',
                                                  style:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).bodyMedium.override(
                                                        fontFamily: 'SFPRO',
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                0.29,
                                                0.27,
                                              ),
                                              child: Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      40,
                                                      75,
                                                      0,
                                                      0,
                                                    ),
                                                child: Container(
                                                  width: 200,
                                                  child: TextFormField(
                                                    controller: _model
                                                        .lnamefiTextController,
                                                    focusNode:
                                                        _model.lnamefiFocusNode,
                                                    autofocus: false,
                                                    enabled: true,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle:
                                                          FlutterFlowTheme.of(
                                                                context,
                                                              ).labelMedium
                                                              .override(
                                                                fontFamily:
                                                                    'SFPRO',
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                      hintText: 'TextField',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                context,
                                                              ).labelMedium
                                                              .override(
                                                                fontFamily:
                                                                    'SFPRO',
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                    0x00000000,
                                                                  ),
                                                                  width: 1,
                                                                ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                    0x00000000,
                                                                  ),
                                                                  width: 1,
                                                                ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                      errorBorder: OutlineInputBorder(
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
                                                      fillColor:
                                                          FlutterFlowTheme.of(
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
                                                    cursorColor:
                                                        FlutterFlowTheme.of(
                                                          context,
                                                        ).primaryText,
                                                    enableInteractiveSelection:
                                                        true,
                                                    validator: _model
                                                        .lnamefiTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                0.16,
                                                -0.9,
                                              ),
                                              child: Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0,
                                                      110,
                                                      0,
                                                      0,
                                                    ),
                                                child: Container(
                                                  width: 200,
                                                  child: TextFormField(
                                                    controller: _model
                                                        .phonefiTextController,
                                                    focusNode:
                                                        _model.phonefiFocusNode,
                                                    autofocus: false,
                                                    enabled: true,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle:
                                                          FlutterFlowTheme.of(
                                                                context,
                                                              ).labelMedium
                                                              .override(
                                                                fontFamily:
                                                                    'SFPRO',
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                      hintText: 'TextField',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                context,
                                                              ).labelMedium
                                                              .override(
                                                                fontFamily:
                                                                    'SFPRO',
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                    0x00000000,
                                                                  ),
                                                                  width: 1,
                                                                ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                    0x00000000,
                                                                  ),
                                                                  width: 1,
                                                                ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                      errorBorder: OutlineInputBorder(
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
                                                      fillColor:
                                                          FlutterFlowTheme.of(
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
                                                    cursorColor:
                                                        FlutterFlowTheme.of(
                                                          context,
                                                        ).primaryText,
                                                    enableInteractiveSelection:
                                                        true,
                                                    validator: _model
                                                        .phonefiTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                0.45,
                                                0.01,
                                              ),
                                              child: Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0,
                                                      40,
                                                      0,
                                                      0,
                                                    ),
                                                child: Container(
                                                  width: 200,
                                                  child: TextFormField(
                                                    controller: _model
                                                        .fnamefiTextController,
                                                    focusNode:
                                                        _model.fnamefiFocusNode,
                                                    autofocus: false,
                                                    enabled: true,
                                                    obscureText: false,
                                                    decoration: InputDecoration(
                                                      isDense: true,
                                                      labelStyle:
                                                          FlutterFlowTheme.of(
                                                                context,
                                                              ).labelMedium
                                                              .override(
                                                                fontFamily:
                                                                    'SFPRO',
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                      hintText: 'TextField',
                                                      hintStyle:
                                                          FlutterFlowTheme.of(
                                                                context,
                                                              ).labelMedium
                                                              .override(
                                                                fontFamily:
                                                                    'SFPRO',
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                    0x00000000,
                                                                  ),
                                                                  width: 1,
                                                                ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                            borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                    0x00000000,
                                                                  ),
                                                                  width: 1,
                                                                ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                          ),
                                                      errorBorder: OutlineInputBorder(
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
                                                      fillColor:
                                                          FlutterFlowTheme.of(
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
                                                    cursorColor:
                                                        FlutterFlowTheme.of(
                                                          context,
                                                        ).primaryText,
                                                    enableInteractiveSelection:
                                                        true,
                                                    validator: _model
                                                        .fnamefiTextControllerValidator
                                                        .asValidator(context),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                -0.87,
                                                -1.26,
                                              ),
                                              child: Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      5,
                                                      85,
                                                      0,
                                                      0,
                                                    ),
                                                child: Text(
                                                  ' Last Name - ',
                                                  style:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).bodyMedium.override(
                                                        fontFamily: 'SFPRO',
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                -0.2,
                                                0.76,
                                              ),
                                              child: Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0,
                                                      180,
                                                      0,
                                                      10,
                                                    ),
                                                  child: FFButtonWidget(
                                                  onPressed: () async {
                                                    final firstName = _model
                                                        .fnamefiTextController
                                                        .text
                                                        .trim();
                                                    final lastName = _model
                                                        .lnamefiTextController
                                                        .text
                                                        .trim();
                                                    final phone = _model
                                                        .phonefiTextController
                                                        .text
                                                        .trim();
                                                    final userRef =
                                                        currentUserReference;
                                                    if (userRef == null) {
                                                      ScaffoldMessenger.of(context)
                                                          .showSnackBar(
                                                        const SnackBar(
                                                          content: Text(
                                                            'Please sign in before updating your profile.',
                                                          ),
                                                        ),
                                                      );
                                                      return;
                                                    }
                                                    if (firstName.isEmpty ||
                                                        lastName.isEmpty ||
                                                        !RegExp(r'^[6-9]\d{9}$')
                                                            .hasMatch(phone)) {
                                                      ScaffoldMessenger.of(context)
                                                          .showSnackBar(
                                                        const SnackBar(
                                                          content: Text(
                                                            'Enter your name and a valid 10-digit mobile number.',
                                                          ),
                                                        ),
                                                      );
                                                      return;
                                                    }
                                                    try {
                                                      await userRef.set(
                                                        createGrahRecordData(
                                                          gfname: firstName,
                                                          glname: lastName,
                                                          gphone: phone,
                                                          phoneNumber: phone,
                                                        ),
                                                        SetOptions(merge: true),
                                                      );
                                                      if (!context.mounted) return;
                                                      ScaffoldMessenger.of(context)
                                                          .showSnackBar(
                                                        const SnackBar(
                                                          content: Text(
                                                            'Profile updated successfully.',
                                                          ),
                                                        ),
                                                      );
                                                    } on FirebaseException catch (error) {
                                                      if (!context.mounted) return;
                                                      ScaffoldMessenger.of(context)
                                                          .showSnackBar(
                                                        SnackBar(
                                                          content: Text(
                                                            'Unable to update profile: ${error.message ?? error.code}',
                                                          ),
                                                        ),
                                                      );
                                                    }
                                                  },
                                                  text: 'Update Profile',
                                                  options: FFButtonOptions(
                                                    height: 40,
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          16,
                                                          0,
                                                          16,
                                                          0,
                                                        ),
                                                    iconPadding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0,
                                                          0,
                                                          0,
                                                          0,
                                                        ),
                                                    color: FlutterFlowTheme.of(
                                                      context,
                                                    ).primary,
                                                    textStyle:
                                                        FlutterFlowTheme.of(
                                                          context,
                                                        ).titleSmall.override(
                                                          fontFamily: 'SFPRO',
                                                          color: Colors.white,
                                                          letterSpacing: 0.0,
                                                        ),
                                                    elevation: 0,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      24,
                                      0,
                                      24,
                                      0,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                'Account setting',
                                                maxLines: 1,
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).headlineMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      letterSpacing: 0.0,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            context.pushNamed(
                                              VendordashboardWidget.routeName,
                                            );
                                          },
                                          child: wrapWithModel(
                                            model: _model
                                                .profileSettingItemsModel1,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: ProfileSettingItemsWidget(
                                              icon: Icon(FFIcons.kuserCircle),
                                              title: 'Personal information',
                                              activeDivider: false,
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            await requestPermission(
                                              cameraPermission,
                                            );
                                          },
                                          child: wrapWithModel(
                                            model: _model
                                                .profileSettingItemsModel2,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: ProfileSettingItemsWidget(
                                              icon: Icon(FFIcons.kbell),
                                              title: 'Notifications',
                                              activeDivider: false,
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(height: 8)),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      24,
                                      0,
                                      24,
                                      0,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                'Tools',
                                                maxLines: 1,
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).headlineMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      letterSpacing: 0.0,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            context.pushNamed(
                                              TermsandcondWidget.routeName,
                                            );
                                          },
                                          child: wrapWithModel(
                                            model: _model
                                                .profileSettingItemsModel3,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: ProfileSettingItemsWidget(
                                              icon: Icon(FFIcons.kbook),
                                              title: 'Terms of Service',
                                            ),
                                          ),
                                        ),
                                        InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            context.pushNamed(
                                              TermsandprivacyWidget.routeName,
                                            );
                                          },
                                          child: wrapWithModel(
                                            model: _model
                                                .profileSettingItemsModel4,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: ProfileSettingItemsWidget(
                                              icon: Icon(FFIcons.kbook),
                                              title: 'Privacy Policy',
                                              activeDivider: true,
                                            ),
                                          ),
                                        ),
                                      ].divide(SizedBox(height: 8)),
                                    ),
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(
                                        context,
                                      ).secondaryBackground,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                        24,
                                        8,
                                        24,
                                        8,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).secondaryBackground,
                                            ),
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    8,
                                                    8,
                                                  ),
                                              child: InkWell(
                                                splashColor: Colors.transparent,
                                                focusColor: Colors.transparent,
                                                hoverColor: Colors.transparent,
                                                highlightColor:
                                                    Colors.transparent,
                                                onTap: () async {
                                                  GoRouter.of(
                                                    context,
                                                  ).prepareAuthEvent();
                                                  await authManager.signOut();
                                                  GoRouter.of(
                                                    context,
                                                  ).clearRedirectLocation();

                                                  context.goNamedAuth(
                                                    InitailloginWidget
                                                        .routeName,
                                                    context.mounted,
                                                  );
                                                },
                                                child: Text(
                                                  'Log out',
                                                  style:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).headlineLarge.override(
                                                        fontFamily: 'SFPRO',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                              context,
                                                            ).secondaryText,
                                                        letterSpacing: 0.0,
                                                        decoration:
                                                            TextDecoration
                                                                .underline,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).secondaryBackground,
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                1,
                                                0,
                                              ),
                                              child: Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      152,
                                                      8,
                                                      8,
                                                      8,
                                                    ),
                                                child: InkWell(
                                                  splashColor:
                                                      Colors.transparent,
                                                  focusColor:
                                                      Colors.transparent,
                                                  hoverColor:
                                                      Colors.transparent,
                                                  highlightColor:
                                                      Colors.transparent,
                                                  onTap: () async {
                                                    var confirmDialogResponse =
                                                        await showDialog<bool>(
                                                          context: context,
                                                          builder: (alertDialogContext) {
                                                            return AlertDialog(
                                                              title: Text(
                                                                'Account Deletion',
                                                              ),
                                                              content: Text(
                                                                'Are you sure you want to delete account?',
                                                              ),
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () =>
                                                                      Navigator.pop(
                                                                        alertDialogContext,
                                                                        false,
                                                                      ),
                                                                  child: Text(
                                                                    'Cancel',
                                                                  ),
                                                                ),
                                                                TextButton(
                                                                  onPressed: () =>
                                                                      Navigator.pop(
                                                                        alertDialogContext,
                                                                        true,
                                                                      ),
                                                                  child: Text(
                                                                    'Confirm',
                                                                  ),
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                        ) ??
                                                        false;
                                                    await currentUserReference!
                                                        .delete();

                                                    context.pushNamed(
                                                      InitailloginWidget
                                                          .routeName,
                                                    );
                                                  },
                                                  child: Text(
                                                    'Delete Account',
                                                    style:
                                                        FlutterFlowTheme.of(
                                                          context,
                                                        ).headlineLarge.override(
                                                          fontFamily: 'SFPRO',
                                                          color: Color(
                                                            0xFF272626,
                                                          ),
                                                          fontSize: 14,
                                                          letterSpacing: 0.0,
                                                          decoration:
                                                              TextDecoration
                                                                  .underline,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 40)).addToStart(SizedBox(height: 50)),
                              ),
                            ),
                          ),
                        ],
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
