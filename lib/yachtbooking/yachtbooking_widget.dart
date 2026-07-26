import '/auth/base_auth_user_provider.dart';
import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/rous_widget.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import 'yachtbooking_model.dart';
export 'yachtbooking_model.dart';

class YachtbookingWidget extends StatefulWidget {
  const YachtbookingWidget({
    super.key,
    this.image,
    String? description,
    this.price,
    this.yref,
  }) : this.description = description ?? 'desc';

  final String? image;
  final String description;
  final int? price;
  final DocumentReference? yref;

  static String routeName = 'yachtbooking';
  static String routePath = '/yachtbooking';

  @override
  State<YachtbookingWidget> createState() => _YachtbookingWidgetState();
}

class _YachtbookingWidgetState extends State<YachtbookingWidget> {
  late YachtbookingModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => YachtbookingModel());

    _model.textController1 ??= TextEditingController();
    _model.textFieldFocusNode1 ??= FocusNode();

    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();

    _model.textController3 ??= TextEditingController();
    _model.textFieldFocusNode3 ??= FocusNode();

    _model.textController4 ??= TextEditingController();
    _model.textFieldFocusNode4 ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.yref == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Yacht Booking')),
        body: const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text('This yacht is unavailable. Please return to Explore and choose a yacht again.', textAlign: TextAlign.center),
          ),
        ),
      );
    }
    return StreamBuilder<YachtsRecord>(
      stream: YachtsRecord.getDocument(widget.yref!),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50,
                height: 50,
                child: SpinKitWanderingCubes(
                  color: FlutterFlowTheme.of(context).primary,
                  size: 50,
                ),
              ),
            ),
          );
        }

        final yachtbookingYachtsRecord = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: Color(0x00FFFFFF),
              automaticallyImplyLeading: false,
              leading: FlutterFlowIconButton(
                borderColor: Colors.transparent,
                borderRadius: 30,
                borderWidth: 1,
                buttonSize: 55,
                icon: Icon(
                  Icons.chevron_left_rounded,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 25,
                ),
                onPressed: () async {
                  context.safePop();
                },
              ),
              title: Text(
                'Yacht Booking',
                style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'SFPRO',
                  fontSize: 18,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              actions: [],
              centerTitle: false,
              elevation: 0,
            ),
            body: SafeArea(
              top: true,
              child: Stack(
                children: [
                  Stack(
                    children: [
                      SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(16),
                                topRight: Radius.circular(16),
                                bottomLeft: Radius.circular(12),
                                bottomRight: Radius.circular(12),
                              ),
                              child: Container(
                                width: double.infinity,
                                height: 240,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(
                                    context,
                                  ).secondaryBackground,
                                  image: DecorationImage(
                                    fit: BoxFit.cover,
                                    image: const AssetImage('assets/images/nanda-removebg.png'),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 12,
                                      color: Color(0x0000001A),
                                      offset: Offset(0, 4),
                                      spreadRadius: 1,
                                    ),
                                  ],
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(16),
                                    topRight: Radius.circular(16),
                                    bottomLeft: Radius.circular(12),
                                    bottomRight: Radius.circular(12),
                                  ),
                                ),
                                child: Builder(
                                  builder: (context) {
                                    final mk = yachtbookingYachtsRecord.ok
                                        .toList();

                                    return Stack(
                                      children: List.generate(mk.length, (
                                        mkIndex,
                                      ) {
                                        final mkItem = mk[mkIndex];
                                        return ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            0,
                                          ),
                                          child: Image.network(
                                            mkItem,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                        );
                                      }),
                                    );
                                  },
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                16,
                                0,
                                16,
                                0,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      12,
                                      16,
                                      0,
                                      0,
                                    ),
                                    child: Text(
                                      'Yacht Details',
                                      style: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF1A1A1A),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                  Container(
                                    width: 400,
                                    height: 100,
                                    decoration: BoxDecoration(
                                      color: FlutterFlowTheme.of(
                                        context,
                                      ).secondaryBackground,
                                    ),
                                    child: Builder(
                                      builder: (context) {
                                        final aks = yachtbookingYachtsRecord.ok
                                            .toList()
                                            .take(4)
                                            .toList();

                                        return ListView.separated(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10,
                                          ),
                                          shrinkWrap: true,
                                          scrollDirection: Axis.horizontal,
                                          itemCount: aks.length,
                                          separatorBuilder: (_, __) =>
                                              SizedBox(width: 10),
                                          itemBuilder: (context, aksIndex) {
                                            final aksItem = aks[aksIndex];
                                            return InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                await Navigator.push(
                                                  context,
                                                  PageTransition(
                                                    type:
                                                        PageTransitionType.fade,
                                                    child:
                                                        FlutterFlowExpandedImageView(
                                                          image: Image.network(
                                                            aksItem,
                                                            fit: BoxFit.contain,
                                                          ),
                                                          allowRotation: false,
                                                          tag: aksItem,
                                                          useHeroAnimation:
                                                              true,
                                                        ),
                                                  ),
                                                );
                                              },
                                              child: Hero(
                                                tag: aksItem,
                                                transitionOnUserGestures: true,
                                                child: ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  child: Image.network(
                                                    aksItem,
                                                    width: 100,
                                                    height: 180,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ].divide(SizedBox(height: 8)),
                              ),
                            ),
                            Divider(
                              height: 1,
                              thickness: 1,
                              indent: 12,
                              endIndent: 12,
                              color: Color(0xFFE5E7EB),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                16,
                                0,
                                16,
                                0,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      12,
                                      16,
                                      0,
                                      4,
                                    ),
                                    child: Text(
                                      'About This Yacht',
                                      style: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF1A1A1A),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      12,
                                      0,
                                      0,
                                      12,
                                    ),
                                    child: Text(
                                      widget.description,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF6B7280),
                                            fontSize: 14,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      12,
                                      0,
                                      0,
                                      12,
                                    ),
                                    child: Text(
                                      'Yacht Timing - ${yachtbookingYachtsRecord.ytime}',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF6B7280),
                                            fontSize: 14,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w900,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      12,
                                      0,
                                      0,
                                      12,
                                    ),
                                    child: Text(
                                      'Yacht Availability - ${yachtbookingYachtsRecord.yda}',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF6B7280),
                                            fontSize: 14,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w900,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      12,
                                      0,
                                      0,
                                      12,
                                    ),
                                    child: Text(
                                      'Select Yacht Route - ',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF6B7280),
                                            fontSize: 14,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w900,
                                          ),
                                    ),
                                  ),
                                  Builder(
                                    builder: (context) {
                                      final rlist = yachtbookingYachtsRecord
                                          .routess
                                          .toList();

                                      return ListView.builder(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount: rlist.length,
                                        itemBuilder: (context, rlistIndex) {
                                          final rlistItem = rlist[rlistIndex];
                                          return InkWell(
                                            splashColor: Colors.transparent,
                                            focusColor: Colors.transparent,
                                            hoverColor: Colors.transparent,
                                            highlightColor: Colors.transparent,
                                            onTap: () async {
                                              _model.selectedRoute = rlistItem;
                                              _model.selectedIndex = rlistIndex;
                                              safeSetState(() {});
                                              if (rlistItem.route ==
                                                  'Sailing') {
                                                _model.sra = rlistItem;
                                                _model.baseAmount = 0.0;
                                                _model.finalAmoun = 0.0;
                                                _model.bookingHours = 0;
                                                _model.gstAmount = 0.0;
                                                safeSetState(() {});
                                              } else {
                                                _model.bookingHours = 0;
                                                _model.baseAmount =
                                                    rlistItem.price;
                                                _model.gstAmount =
                                                    rlistItem.price * 0.18;
                                                _model.finalAmoun =
                                                    _model.baseAmount +
                                                    _model.gstAmount;
                                                safeSetState(() {});
                                              }

                                              var confirmDialogResponse =
                                                  await showDialog<bool>(
                                                    context: context,
                                                    builder: (alertDialogContext) {
                                                      return AlertDialog(
                                                        title: Text(
                                                          'Selected Route ',
                                                        ),
                                                        content: Text(
                                                          'Selected Route is - ${rlistItem.route}',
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
                                                            child: Text('Okay'),
                                                          ),
                                                        ],
                                                      );
                                                    },
                                                  ) ??
                                                  false;

                                              await widget.yref!.update(
                                                createYachtsRecordData(
                                                  tempPrice: _model
                                                      .selectedRoute
                                                      ?.price,
                                                ),
                                              );
                                            },
                                            child: RousWidget(
                                              key: Key(
                                                'Keyetu_${rlistIndex}_of_${rlist.length}',
                                              ),
                                              rpr: rlistItem.route,
                                              rpices: rlistItem.price,
                                              isSelect:
                                                  rlistIndex ==
                                                  _model.selectedIndex,
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ].divide(SizedBox(height: 12)),
                              ),
                            ),
                            Divider(
                              height: 1,
                              thickness: 1,
                              indent: 12,
                              endIndent: 12,
                              color: Color(0xFFE5E7EB),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                16,
                                0,
                                16,
                                0,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      12,
                                      16,
                                      0,
                                      4,
                                    ),
                                    child: Text(
                                      'Select Booking Dates',
                                      style: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF1A1A1A),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(12),
                                    child: Container(
                                      width: double.infinity,
                                      height: 56,
                                      decoration: BoxDecoration(
                                        color: FlutterFlowTheme.of(
                                          context,
                                        ).secondaryBackground,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: Color(0xFFE5E7EB),
                                          width: 1,
                                        ),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          16,
                                          0,
                                          16,
                                          0,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Check-in Date',
                                                    style:
                                                        FlutterFlowTheme.of(
                                                          context,
                                                        ).bodySmall.override(
                                                          fontFamily: 'SFPRO',
                                                          color:
                                                              FlutterFlowTheme.of(
                                                                context,
                                                              ).secondaryText,
                                                          letterSpacing: 0.0,
                                                        ),
                                                  ),
                                                  Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    children: [
                                                      Icon(
                                                        Icons.calendar_today,
                                                        color: Color(
                                                          0xFFEF4444,
                                                        ),
                                                        size: 22,
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional.fromSTEB(
                                                              25,
                                                              0,
                                                              0,
                                                              0,
                                                            ),
                                                        child: InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            await showDialog(
                                                              context: context,
                                                              builder:
                                                                  (
                                                                    alertDialogContext,
                                                                  ) {
                                                                    return AlertDialog(
                                                                      title: Text(
                                                                        'Yacht Guidelines',
                                                                      ),
                                                                      content: Text(
                                                                        'Yacht Booking Timings Between 5 Am - 8 Pm',
                                                                      ),
                                                                      actions: [
                                                                        TextButton(
                                                                          onPressed: () => Navigator.pop(
                                                                            alertDialogContext,
                                                                          ),
                                                                          child: Text(
                                                                            'Ok',
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    );
                                                                  },
                                                            );
                                                            final _datePickedDate = await showDatePicker(
                                                              context: context,
                                                              initialDate:
                                                                  getCurrentTimestamp,
                                                              firstDate:
                                                                  getCurrentTimestamp,
                                                              lastDate:
                                                                  DateTime(
                                                                    2050,
                                                                  ),
                                                              builder: (context, child) {
                                                                return wrapInMaterialDatePickerTheme(
                                                                  context,
                                                                  child!,
                                                                  headerBackgroundColor:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).primary,
                                                                  headerForegroundColor:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).info,
                                                                  headerTextStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).headlineLarge.override(
                                                                        fontFamily:
                                                                            'SFPRO',
                                                                        fontSize:
                                                                            32,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                  pickerBackgroundColor:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).secondaryBackground,
                                                                  pickerForegroundColor:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).primaryText,
                                                                  selectedDateTimeBackgroundColor:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).primary,
                                                                  selectedDateTimeForegroundColor:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).info,
                                                                  actionButtonForegroundColor:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).primaryText,
                                                                  iconSize: 24,
                                                                );
                                                              },
                                                            );

                                                            TimeOfDay?
                                                            _datePickedTime;
                                                            if (_datePickedDate !=
                                                                null) {
                                                              _datePickedTime = await showTimePicker(
                                                                context:
                                                                    context,
                                                                initialTime:
                                                                    TimeOfDay.fromDateTime(
                                                                      getCurrentTimestamp,
                                                                    ),
                                                                builder: (context, child) {
                                                                  return wrapInMaterialTimePickerTheme(
                                                                    context,
                                                                    child!,
                                                                    headerBackgroundColor:
                                                                        FlutterFlowTheme.of(
                                                                          context,
                                                                        ).primary,
                                                                    headerForegroundColor:
                                                                        FlutterFlowTheme.of(
                                                                          context,
                                                                        ).info,
                                                                    headerTextStyle: FlutterFlowTheme.of(context).headlineLarge.override(
                                                                      fontFamily:
                                                                          'SFPRO',
                                                                      fontSize:
                                                                          32,
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                    ),
                                                                    pickerBackgroundColor:
                                                                        FlutterFlowTheme.of(
                                                                          context,
                                                                        ).secondaryBackground,
                                                                    pickerForegroundColor:
                                                                        FlutterFlowTheme.of(
                                                                          context,
                                                                        ).primaryText,
                                                                    selectedDateTimeBackgroundColor:
                                                                        FlutterFlowTheme.of(
                                                                          context,
                                                                        ).primary,
                                                                    selectedDateTimeForegroundColor:
                                                                        FlutterFlowTheme.of(
                                                                          context,
                                                                        ).info,
                                                                    actionButtonForegroundColor:
                                                                        FlutterFlowTheme.of(
                                                                          context,
                                                                        ).primaryText,
                                                                    iconSize:
                                                                        24,
                                                                  );
                                                                },
                                                              );
                                                            }

                                                            if (_datePickedDate !=
                                                                    null &&
                                                                _datePickedTime !=
                                                                    null) {
                                                              safeSetState(() {
                                                                _model
                                                                    .datePicked = DateTime(
                                                                  _datePickedDate
                                                                      .year,
                                                                  _datePickedDate
                                                                      .month,
                                                                  _datePickedDate
                                                                      .day,
                                                                  _datePickedTime!
                                                                      .hour,
                                                                  _datePickedTime
                                                                      .minute,
                                                                );
                                                              });
                                                            } else if (_model
                                                                    .datePicked !=
                                                                null) {
                                                              safeSetState(() {
                                                                _model.datePicked =
                                                                    getCurrentTimestamp;
                                                              });
                                                            }
                                                          },
                                                          child: Text(
                                                            valueOrDefault<
                                                              String
                                                            >(
                                                              _model.datePicked
                                                                  ?.toString(),
                                                              'Please enter checkin date',
                                                            ),
                                                            style:
                                                                FlutterFlowTheme.of(
                                                                  context,
                                                                ).bodyMedium.override(
                                                                  fontFamily:
                                                                      'SFPRO',
                                                                  color: Color(
                                                                    0xFF797777,
                                                                  ),
                                                                  fontSize: 14,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(height: 12)),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  16,
                                  0,
                                  16,
                                  0,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                        12,
                                        16,
                                        0,
                                        4,
                                      ),
                                      child: Text(
                                        'Select Booking Hours Only For Sailing Route',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF1A1A1A),
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(12),
                                      child: Container(
                                        width: double.infinity,
                                        height: 56,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: Color(0xFFE5E7EB),
                                            width: 1,
                                          ),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                16,
                                                0,
                                                16,
                                                0,
                                              ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      'Select Booking Hours(Optional)',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodySmall.override(
                                                            fontFamily: 'SFPRO',
                                                            color:
                                                                FlutterFlowTheme.of(
                                                                  context,
                                                                ).secondaryText,
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceEvenly,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          'Booking Hours  -',
                                                          style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                            font: GoogleFonts.openSans(
                                                              fontWeight:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .bodyMedium
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .bodyMedium
                                                                      .fontStyle,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                      context,
                                                                    )
                                                                    .bodyMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                      context,
                                                                    )
                                                                    .bodyMedium
                                                                    .fontStyle,
                                                          ),
                                                        ),
                                                        Container(
                                                          width: 120,
                                                          height: 40,
                                                          decoration: BoxDecoration(
                                                            color: FlutterFlowTheme.of(
                                                              context,
                                                            ).secondaryBackground,
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  8,
                                                                ),
                                                            shape: BoxShape
                                                                .rectangle,
                                                          ),
                                                          child: FlutterFlowCountController(
                                                            decrementIconBuilder: (enabled) => Icon(
                                                              Icons
                                                                  .remove_rounded,
                                                              color: enabled
                                                                  ? FlutterFlowTheme.of(
                                                                      context,
                                                                    ).secondaryText
                                                                  : FlutterFlowTheme.of(
                                                                      context,
                                                                    ).alternate,
                                                              size: 24,
                                                            ),
                                                            incrementIconBuilder: (enabled) => Icon(
                                                              Icons.add_rounded,
                                                              color: enabled
                                                                  ? FlutterFlowTheme.of(
                                                                      context,
                                                                    ).primary
                                                                  : FlutterFlowTheme.of(
                                                                      context,
                                                                    ).alternate,
                                                              size: 24,
                                                            ),
                                                            countBuilder: (count) => Text(
                                                              count.toString(),
                                                              style:
                                                                  FlutterFlowTheme.of(
                                                                    context,
                                                                  ).titleLarge.override(
                                                                    fontFamily:
                                                                        'SFPRO',
                                                                    letterSpacing:
                                                                        0.0,
                                                                  ),
                                                            ),
                                                            count:
                                                                _model.countControllerValue ??=
                                                                    0,
                                                            updateCount: (count) async {
                                                              safeSetState(
                                                                () =>
                                                                    _model.countControllerValue =
                                                                        count,
                                                              );
                                                              if ((_model.selectedRoute !=
                                                                      null) &&
                                                                  (_model
                                                                          .selectedRoute
                                                                          ?.route ==
                                                                      'Sailing')) {
                                                                _model.bookingHours =
                                                                    _model
                                                                        .bookingHours;
                                                                _model.baseAmount =
                                                                    (_model
                                                                        .countControllerValue!) *
                                                                    _model
                                                                        .selectedRoute!
                                                                        .price;
                                                                _model.gstAmount =
                                                                    _model
                                                                        .baseAmount *
                                                                    0.18;
                                                                _model.finalAmoun =
                                                                    _model
                                                                        .baseAmount +
                                                                    _model
                                                                        .gstAmount;
                                                                safeSetState(
                                                                  () {},
                                                                );
                                                              }
                                                            },
                                                            stepSize: 1,
                                                            contentPadding:
                                                                EdgeInsetsDirectional.fromSTEB(
                                                                  12,
                                                                  0,
                                                                  12,
                                                                  0,
                                                                ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(height: 12)),
                                ),
                              ),
                            ),
                            Divider(
                              height: 1,
                              thickness: 1,
                              indent: 12,
                              endIndent: 12,
                              color: Color(0xFFE5E7EB),
                            ),
                            Form(
                              key: _model.formKey,
                              autovalidateMode: AutovalidateMode.always,
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  16,
                                  0,
                                  16,
                                  0,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                        12,
                                        16,
                                        0,
                                        4,
                                      ),
                                      child: Text(
                                        'Booking Details',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF1A1A1A),
                                              letterSpacing: 0.2,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ),
                                    TextFormField(
                                      controller: _model.textController1,
                                      focusNode: _model.textFieldFocusNode1,
                                      autofocus: false,
                                      textCapitalization:
                                          TextCapitalization.words,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText: 'Full Name',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF9CA3AF),
                                              fontSize: 14,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w500,
                                            ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFE5E7EB),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(
                                          context,
                                        ).secondaryBackground,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                              12,
                                              0,
                                              12,
                                              0,
                                            ),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF1A1A1A),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                      keyboardType: TextInputType.name,
                                      validator: _model.textController1Validator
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
                                      controller: _model.textController2,
                                      focusNode: _model.textFieldFocusNode2,
                                      autofocus: false,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText: 'Phone Number',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF9CA3AF),
                                              fontSize: 14,
                                              letterSpacing: 0.0,
                                            ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFE5E7EB),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(
                                          context,
                                        ).secondaryBackground,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                              12,
                                              0,
                                              12,
                                              0,
                                            ),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF1A1A1A),
                                            fontSize: 14,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                      keyboardType: TextInputType.phone,
                                      validator: _model.textController2Validator
                                          .asValidator(context),
                                    ),
                                    TextFormField(
                                      controller: _model.textController3,
                                      focusNode: _model.textFieldFocusNode3,
                                      autofocus: false,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText: 'Email Address',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF9CA3AF),
                                              fontSize: 14,
                                              letterSpacing: 0.0,
                                            ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFE5E7EB),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(
                                          context,
                                        ).secondaryBackground,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                              12,
                                              0,
                                              12,
                                              0,
                                            ),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF1A1A1A),
                                            fontSize: 14,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                      keyboardType: TextInputType.emailAddress,
                                      validator: _model.textController3Validator
                                          .asValidator(context),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(),
                                      child: Container(
                                        width: double.infinity,
                                        height: 56,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryBackground,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: Color(0xFFE5E7EB),
                                            width: 1,
                                          ),
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                16,
                                                0,
                                                16,
                                                0,
                                              ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                            -1,
                                                            0,
                                                          ),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional.fromSTEB(
                                                              0,
                                                              5,
                                                              0,
                                                              0,
                                                            ),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceAround,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Text(
                                                              'No of Guests  -',
                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                font: GoogleFonts.openSans(
                                                                  fontWeight:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).bodyMedium.fontWeight,
                                                                  fontStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).bodyMedium.fontStyle,
                                                                ),
                                                                fontSize: 14,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .bodyMedium
                                                                        .fontWeight,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                              ),
                                                            ),
                                                            Container(
                                                              width: 120,
                                                              height: 40,
                                                              decoration: BoxDecoration(
                                                                color: FlutterFlowTheme.of(
                                                                  context,
                                                                ).secondaryBackground,
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      8,
                                                                    ),
                                                                shape: BoxShape
                                                                    .rectangle,
                                                              ),
                                                              child: FlutterFlowCountController(
                                                                decrementIconBuilder: (enabled) => Icon(
                                                                  Icons
                                                                      .remove_rounded,
                                                                  color: enabled
                                                                      ? FlutterFlowTheme.of(
                                                                          context,
                                                                        ).secondaryText
                                                                      : FlutterFlowTheme.of(
                                                                          context,
                                                                        ).alternate,
                                                                  size: 24,
                                                                ),
                                                                incrementIconBuilder: (enabled) => Icon(
                                                                  Icons
                                                                      .add_rounded,
                                                                  color: enabled
                                                                      ? FlutterFlowTheme.of(
                                                                          context,
                                                                        ).primary
                                                                      : FlutterFlowTheme.of(
                                                                          context,
                                                                        ).alternate,
                                                                  size: 24,
                                                                ),
                                                                countBuilder: (count) => Text(
                                                                  count
                                                                      .toString(),
                                                                  style: FlutterFlowTheme.of(context)
                                                                      .titleLarge
                                                                      .override(
                                                                        fontFamily:
                                                                            'SFPRO',
                                                                        letterSpacing:
                                                                            0.0,
                                                                      ),
                                                                ),
                                                                count:
                                                                    _model.guestsValue ??=
                                                                        0,
                                                                updateCount:
                                                                    (
                                                                      count,
                                                                    ) => safeSetState(
                                                                      () => _model.guestsValue =
                                                                          count,
                                                                    ),
                                                                stepSize: 1,
                                                                maximum:
                                                                    yachtbookingYachtsRecord
                                                                        .ycap,
                                                                contentPadding:
                                                                    EdgeInsetsDirectional.fromSTEB(
                                                                      12,
                                                                      0,
                                                                      12,
                                                                      0,
                                                                    ),
                                                              ),
                                                            ),
                                                          ],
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
                                    ),
                                    Text(
                                      'Maximum guests allowed: ${yachtbookingYachtsRecord.ycap.toString()}',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: FlutterFlowTheme.of(
                                              context,
                                            ).accent4,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                    TextFormField(
                                      controller: _model.textController4,
                                      focusNode: _model.textFieldFocusNode4,
                                      autofocus: false,
                                      obscureText: false,
                                      decoration: InputDecoration(
                                        labelText:
                                            'Special Requests (Optional)',
                                        labelStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF9CA3AF),
                                              fontSize: 14,
                                              letterSpacing: 0.0,
                                            ),
                                        hintStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              fontFamily: 'SFPRO',
                                              letterSpacing: 0.0,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0xFFE5E7EB),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(
                                            color: Color(0x00000000),
                                            width: 1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        filled: true,
                                        fillColor: FlutterFlowTheme.of(
                                          context,
                                        ).secondaryBackground,
                                        contentPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                              12,
                                              0,
                                              12,
                                              0,
                                            ),
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF1A1A1A),
                                            fontSize: 14,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                          ),
                                      maxLines: 3,
                                      minLines: 3,
                                      keyboardType: TextInputType.multiline,
                                      validator: _model.textController4Validator
                                          .asValidator(context),
                                    ),
                                  ].divide(SizedBox(height: 12)),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                16,
                                0,
                                16,
                                0,
                              ),
                              child: Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(
                                    context,
                                  ).secondaryBackground,
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 5,
                                      color: Color(0x1A000000),
                                      offset: Offset(0, 2),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Align(
                                            alignment: AlignmentDirectional(
                                              0,
                                              0,
                                            ),
                                            child: Text(
                                              'Price Summary',
                                              textAlign: TextAlign.center,
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    letterSpacing: 0.0,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Daily Rate',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SFPRO',
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                          ),
                                          Text(
                                            '₹${valueOrDefault<String>(_model.selectedRoute?.price?.toString(), '0')}',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SFPRO',
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'GST',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SFPRO',
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                          Align(
                                            alignment: AlignmentDirectional(
                                              1,
                                              -1,
                                            ),
                                            child: Text(
                                              '₹${_model.gstAmount.toString()}',
                                              textAlign: TextAlign.center,
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Per Hour Price',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SFPRO',
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                          Align(
                                            alignment: AlignmentDirectional(
                                              1,
                                              -1,
                                            ),
                                            child: Text(
                                              '₹${_model.baseAmount.toString()}',
                                              textAlign: TextAlign.center,
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Stack(
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Total Payable',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).titleMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                              Stack(
                                                children: [
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                          -0.19,
                                                          0.45,
                                                        ),
                                                    child: Text(
                                                      '₹${_model.finalAmoun.toString()}',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).titleMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color:
                                                                FlutterFlowTheme.of(
                                                                  context,
                                                                ).primary,
                                                            letterSpacing: 2,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Inclusive of all taxes',
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily: 'SFPRO',
                                                  letterSpacing: 0.0,
                                                ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        decoration: BoxDecoration(),
                                        child: Padding(
                                          padding: EdgeInsets.all(12),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Theme(
                                                data: ThemeData(
                                                  checkboxTheme: CheckboxThemeData(
                                                    visualDensity:
                                                        VisualDensity.compact,
                                                    materialTapTargetSize:
                                                        MaterialTapTargetSize
                                                            .shrinkWrap,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4,
                                                          ),
                                                    ),
                                                  ),
                                                  unselectedWidgetColor: Color(
                                                    0xFF718096,
                                                  ),
                                                ),
                                                child: Checkbox(
                                                  value:
                                                      _model.checkboxValue ??=
                                                          false,
                                                  onChanged: (newValue) async {
                                                    safeSetState(
                                                      () =>
                                                          _model.checkboxValue =
                                                              newValue!,
                                                    );
                                                  },
                                                  side:
                                                      (Color(0xFF718096) !=
                                                          null)
                                                      ? BorderSide(
                                                          width: 2,
                                                          color: Color(
                                                            0xFF718096,
                                                          )!,
                                                        )
                                                      : null,
                                                  activeColor: Color(
                                                    0xFF1A365D,
                                                  ),
                                                  checkColor: Colors.white,
                                                ),
                                              ),
                                              Expanded(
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
                                                    context.pushNamed(
                                                      InstructWidget.routeName,
                                                    );
                                                  },
                                                  child: Text(
                                                    'I acknowledge that I have read, understood, and agree to follow the security instructions.',
                                                    textAlign: TextAlign.start,
                                                    style:
                                                        FlutterFlowTheme.of(
                                                          context,
                                                        ).bodyMedium.override(
                                                          fontFamily: 'SFPRO',
                                                          color: Color(
                                                            0xFF628ED9,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          lineHeight: 1.5,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                            ].divide(SizedBox(width: 12)),
                                          ),
                                        ),
                                      ),
                                      if (_model.checkboxValue == true)
                                        FFButtonWidget(
                                          onPressed: () async {
                                            if (!loggedIn) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                    'Please sign in before making a booking.',
                                                  ),
                                                ),
                                              );
                                              return;
                                            }
                                            if (!(_model.formKey.currentState
                                                    ?.validate() ??
                                                false)) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                    'Please complete the booking details.',
                                                  ),
                                                ),
                                              );
                                              return;
                                            }
                                            if (_model.datePicked == null ||
                                                _model.selectedRoute == null ||
                                                _model.finalAmoun <= 0 ||
                                                _model.checkboxValue != true) {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                    'Choose a route and date, then accept the booking instructions.',
                                                  ),
                                                ),
                                              );
                                              return;
                                            }
                                            _model
                                                .field = await queryBookRecordOnce(
                                              queryBuilder: (bookRecord) =>
                                                  bookRecord.where(
                                                    'yachtref',
                                                    isEqualTo:
                                                        yachtbookingYachtsRecord
                                                            .reference,
                                                  ),
                                              singleRecord: true,
                                            ).then((s) => s.firstOrNull);

                                            var bookRecordReference = BookRecord
                                                .collection
                                                .doc();
                                            await bookRecordReference.set({
                                              ...createBookRecordData(
                                                fullname:
                                                    _model.textController1.text,
                                                uemail:
                                                    _model.textController3.text,
                                                uphone:
                                                    _model.textController2.text,
                                                nog: _model.guestsValue,
                                                splreq:
                                                    _model.textController4.text,
                                                vendorid:
                                                    yachtbookingYachtsRecord
                                                        .vendorid,
                                                usid: currentUserUid,
                                                status: 'pending',
                                                yachtref:
                                                    yachtbookingYachtsRecord
                                                        .reference,
                                                cin: _model.datePicked,
                                                bookedyacht:
                                                    yachtbookingYachtsRecord
                                                        .yname,
                                                bpick: yachtbookingYachtsRecord
                                                    .ypick,
                                                bcomp: yachtbookingYachtsRecord
                                                    .comp,
                                                broute: yachtbookingYachtsRecord
                                                    .yloc,
                                                vendorearning:
                                                    _model.finalAmoun * 0.8,
                                                adminearn:
                                                    _model.finalAmoun * 0.2,
                                                usrou:
                                                    (_model.selectedRoute
                                                            ?.toMap())
                                                        ?.toString(),
                                                isamountpaid: false,
                                                vendorRef:
                                                    yachtbookingYachtsRecord
                                                        .vendorRef,
                                                selRout:
                                                    _model.selectedRoute?.route,
                                                bcname: yachtbookingYachtsRecord
                                                    .cname,
                                                bcnum: yachtbookingYachtsRecord
                                                    .cnum,
                                                bprice: _model.finalAmoun,
                                                useref: currentUserReference,
                                              ),
                                              ...mapToFirestore({
                                                'createdAt':
                                                    FieldValue.serverTimestamp(),
                                              }),
                                            });
                                            _model.vendsss =
                                                BookRecord.getDocumentFromData({
                                                  ...createBookRecordData(
                                                    fullname: _model
                                                        .textController1
                                                        .text,
                                                    uemail: _model
                                                        .textController3
                                                        .text,
                                                    uphone: _model
                                                        .textController2
                                                        .text,
                                                    nog: _model.guestsValue,
                                                    splreq: _model
                                                        .textController4
                                                        .text,
                                                    vendorid:
                                                        yachtbookingYachtsRecord
                                                            .vendorid,
                                                    usid: currentUserUid,
                                                    status: 'pending',
                                                    yachtref:
                                                        yachtbookingYachtsRecord
                                                            .reference,
                                                    cin: _model.datePicked,
                                                    bookedyacht:
                                                        yachtbookingYachtsRecord
                                                            .yname,
                                                    bpick:
                                                        yachtbookingYachtsRecord
                                                            .ypick,
                                                    bcomp:
                                                        yachtbookingYachtsRecord
                                                            .comp,
                                                    broute:
                                                        yachtbookingYachtsRecord
                                                            .yloc,
                                                    vendorearning:
                                                        _model.finalAmoun * 0.8,
                                                    adminearn:
                                                        _model.finalAmoun * 0.2,
                                                    usrou:
                                                        (_model.selectedRoute
                                                                ?.toMap())
                                                            ?.toString(),
                                                    isamountpaid: false,
                                                    vendorRef:
                                                        yachtbookingYachtsRecord
                                                            .vendorRef,
                                                    selRout: _model
                                                        .selectedRoute
                                                        ?.route,
                                                    bcname:
                                                        yachtbookingYachtsRecord
                                                            .cname,
                                                    bcnum:
                                                        yachtbookingYachtsRecord
                                                            .cnum,
                                                    bprice: _model.finalAmoun,
                                                    useref:
                                                        currentUserReference,
                                                  ),
                                                  ...mapToFirestore({
                                                    'createdAt': DateTime.now(),
                                                  }),
                                                }, bookRecordReference);
                                            var confirmDialogResponse =
                                                await showDialog<bool>(
                                                  context: context,
                                                  builder: (alertDialogContext) {
                                                    return AlertDialog(
                                                      title: Text('Success'),
                                                      content: Text(
                                                        'Your Booking Request is sent to Vendor',
                                                      ),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                alertDialogContext,
                                                                false,
                                                              ),
                                                          child: Text('Cancel'),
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

                                            context.pushNamed(
                                              TripsLogedWidget.routeName,
                                            );

                                            safeSetState(() {});
                                          },
                                          text: 'Confirm Booking',
                                          options: FFButtonOptions(
                                            width: double.infinity,
                                            height: 50,
                                            padding: EdgeInsets.all(8),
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
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).secondaryBackground,
                                                  letterSpacing: 0.0,
                                                ),
                                            elevation: 2,
                                            borderSide: BorderSide(
                                              color: Colors.transparent,
                                              width: 1,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                        ),
                                    ].divide(SizedBox(height: 12)),
                                  ),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(height: 16)).addToEnd(SizedBox(height: 24)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
