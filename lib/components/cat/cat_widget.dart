import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'cat_model.dart';
export 'cat_model.dart';

class CatWidget extends StatefulWidget {
  const CatWidget({super.key});

  @override
  State<CatWidget> createState() => _CatWidgetState();
}

class _CatWidgetState extends State<CatWidget> {
  late CatModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CatModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Stack(
            children: [
              Image.asset(
                'assets/images/pexels-vince-2265876_imresizer.jpg',
                width: double.infinity,
                height: 300,
                fit: BoxFit.cover,
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20, 40, 20, 0),
                child: Container(),
              ),
              Container(
                width: double.infinity,
                height: 300,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: Image.asset(
                      'assets/images/pexels-vince-2265876_imresizer.jpg',
                    ).image,
                  ),
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Color(0x80000000),
                      Colors.black,
                    ],
                    stops: [0, 0.7, 1],
                    begin: AlignmentDirectional(0, -1),
                    end: AlignmentDirectional(0, 1),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20, 180, 20, 0),
                child: Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Luxury Yacht Experience',
                        style: FlutterFlowTheme.of(context).headlineMedium
                            .override(
                              font: GoogleFonts.montserrat(
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(
                                  context,
                                ).headlineMedium.fontStyle,
                              ),
                              color: Colors.white,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(
                                context,
                              ).headlineMedium.fontStyle,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(12, 12, 12, 12),
            child: Container(
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).primaryBackground,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 4,
                    color: Color(0x33000000),
                    offset: Offset(0, 2),
                    spreadRadius: 0,
                  ),
                ],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 10),
                        child: StreamBuilder<List<YachtsRecord>>(
                          stream: queryYachtsRecord(
                            queryBuilder: (yachtsRecord) => yachtsRecord
                                .where(
                                  'yname',
                                  isGreaterThanOrEqualTo:
                                      _model.searchtext != ''
                                      ? _model.searchtext
                                      : null,
                                )
                                .where(
                                  'yname',
                                  isLessThan: '${_model.searchtext} \'z\'' != ''
                                      ? '${_model.searchtext} \'z\''
                                      : null,
                                ),
                          ),
                          builder: (context, snapshot) {
                            // Customize what your widget looks like when it's loading.
                            if (!snapshot.hasData) {
                              return Center(
                                child: SizedBox(
                                  width: 50,
                                  height: 50,
                                  child: SpinKitWanderingCubes(
                                    color: FlutterFlowTheme.of(context).primary,
                                    size: 50,
                                  ),
                                ),
                              );
                            }
                            List<YachtsRecord> listViewYachtsRecordList =
                                snapshot.data!;

                            return ListView.separated(
                              padding: EdgeInsets.zero,
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: listViewYachtsRecordList.length,
                              separatorBuilder: (_, __) => SizedBox(height: 10),
                              itemBuilder: (context, listViewIndex) {
                                final listViewYachtsRecord =
                                    listViewYachtsRecordList[listViewIndex];
                                return Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                    12,
                                    12,
                                    12,
                                    12,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(12),
                                        ),
                                        child: Container(
                                          width: 110,
                                          height: 110,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(12),
                                            ),
                                          ),
                                          child: Builder(
                                            builder: (context) {
                                              final iss = listViewYachtsRecord
                                                  .ok
                                                  .toList()
                                                  .take(1)
                                                  .toList();

                                              return ListView.builder(
                                                padding: EdgeInsets.zero,
                                                shrinkWrap: true,
                                                scrollDirection: Axis.vertical,
                                                itemCount: iss.length,
                                                itemBuilder: (context, issIndex) {
                                                  final issItem = iss[issIndex];
                                                  return ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          12,
                                                        ),
                                                    child: Image.network(
                                                      issItem,
                                                      width: 100,
                                                      height: 100,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                      Flexible(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                12,
                                                0,
                                                8,
                                                0,
                                              ),
                                          child: Container(
                                            constraints: BoxConstraints(
                                              maxWidth: double.infinity,
                                            ),
                                            decoration: BoxDecoration(),
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    12,
                                                    0,
                                                    0,
                                                    0,
                                                  ),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0,
                                                          0,
                                                          0,
                                                          6,
                                                        ),
                                                    child: Text(
                                                      valueOrDefault<String>(
                                                        functions.capitalizeWords(
                                                          listViewYachtsRecord
                                                              .yname,
                                                        ),
                                                        'Yacht',
                                                      ),
                                                      textAlign:
                                                          TextAlign.start,
                                                      maxLines: 1,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                                context,
                                                              ).headlineSmall
                                                              .override(
                                                                fontFamily:
                                                                    'SFPRO',
                                                                color: Color(
                                                                  0xFF1A1A1A,
                                                                ),
                                                                fontSize: 16,
                                                                letterSpacing:
                                                                    0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                shadows: [
                                                                  Shadow(
                                                                    color: Color(
                                                                      0x26000000,
                                                                    ),
                                                                    offset:
                                                                        Offset(
                                                                          0.0,
                                                                          1.0,
                                                                        ),
                                                                    blurRadius:
                                                                        2.0,
                                                                  ),
                                                                ],
                                                              ),
                                                      overflow:
                                                          TextOverflow.clip,
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0,
                                                          0,
                                                          0,
                                                          4,
                                                        ),
                                                    child: Text(
                                                      '₹${listViewYachtsRecord.routess.firstOrNull?.price?.toString()}/ day',
                                                      maxLines: 1,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF3D3D3D,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0,
                                                          0,
                                                          0,
                                                          4,
                                                        ),
                                                    child: Text(
                                                      'Route - ${listViewYachtsRecord.routess.firstOrNull?.route}',
                                                      maxLines: 1,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF3D3D3D,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0,
                                                          0,
                                                          0,
                                                          12,
                                                        ),
                                                    child: Text(
                                                      '↓${listViewYachtsRecord.ydisc.toString()}% OFF',
                                                      maxLines: 1,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFFFF4D4D,
                                                            ),
                                                            fontSize: 13,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                          ),
                                                    ),
                                                  ),
                                                  Align(
                                                    alignment:
                                                        AlignmentDirectional(
                                                          0,
                                                          0,
                                                        ),
                                                    child: FFButtonWidget(
                                                      onPressed: () async {
                                                        if (listViewYachtsRecord
                                                                .isAvailable ==
                                                            true) {
                                                          context.pushNamed(
                                                            YachtbookingWidget
                                                                .routeName,
                                                            queryParameters: {
                                                              'image': serializeParam(
                                                                listViewYachtsRecord
                                                                    .ok
                                                                    .firstOrNull,
                                                                ParamType
                                                                    .String,
                                                              ),
                                                              'description':
                                                                  serializeParam(
                                                                    listViewYachtsRecord
                                                                        .ydesc,
                                                                    ParamType
                                                                        .String,
                                                                  ),
                                                              'price':
                                                                  serializeParam(
                                                                    listViewYachtsRecord
                                                                        .yprice,
                                                                    ParamType
                                                                        .int,
                                                                  ),
                                                              'yref': serializeParam(
                                                                listViewYachtsRecord
                                                                    .reference,
                                                                ParamType
                                                                    .DocumentReference,
                                                              ),
                                                            }.withoutNulls,
                                                          );
                                                        } else {
                                                          ScaffoldMessenger.of(
                                                            context,
                                                          ).showSnackBar(
                                                            SnackBar(
                                                              content: Text(
                                                                'Yacht is Booked, Try again after some time',
                                                                style: TextStyle(
                                                                  color: FlutterFlowTheme.of(
                                                                    context,
                                                                  ).primaryText,
                                                                ),
                                                              ),
                                                              duration: Duration(
                                                                milliseconds:
                                                                    4000,
                                                              ),
                                                              backgroundColor:
                                                                  FlutterFlowTheme.of(
                                                                    context,
                                                                  ).secondary,
                                                            ),
                                                          );
                                                        }
                                                      },
                                                      text: 'Book Now',
                                                      options: FFButtonOptions(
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
                                                        color:
                                                            FlutterFlowTheme.of(
                                                              context,
                                                            ).primary,
                                                        textStyle:
                                                            FlutterFlowTheme.of(
                                                                  context,
                                                                ).titleSmall
                                                                .override(
                                                                  fontFamily:
                                                                      'SFPRO',
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                ),
                                                        elevation: 0,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          299,
                                                          1,
                                                          0,
                                                          0,
                                                        ),
                                                    child: Text(
                                                      listViewYachtsRecord
                                                          .ydesc,
                                                      textAlign:
                                                          TextAlign.justify,
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).labelSmall.override(
                                                            fontFamily: 'SFPRO',
                                                            fontSize: 1,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(height: 4)),
                                              ),
                                            ),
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
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
