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
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'explore_model.dart';
export 'explore_model.dart';

class ExploreWidget extends StatefulWidget {
  const ExploreWidget({super.key});

  static String routeName = 'Explore';
  static String routePath = '/explore';

  @override
  State<ExploreWidget> createState() => _ExploreWidgetState();
}

class _ExploreWidgetState extends State<ExploreWidget>
    with TickerProviderStateMixin {
  late ExploreModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ExploreModel());

    _model.tabBarController = TabController(
      vsync: this,
      length: 4,
      initialIndex: 0,
    )..addListener(() => safeSetState(() {}));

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
      child: PopScope(
        canPop: false,
        child: Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          body: Container(
            width: double.infinity,
            height: double.infinity,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Stack(
                        children: [
                          wrapWithModel(
                            model: _model.headModel,
                            updateCallback: () => safeSetState(() {}),
                            child: HeadWidget(),
                          ),
                        ],
                      ),
                      Expanded(
                        child: Stack(
                          children: [
                            Align(
                              alignment: AlignmentDirectional(0, 0),
                              child: Column(
                                children: [
                                  Align(
                                    alignment: Alignment(0, 0),
                                    child: TabBar(
                                      isScrollable: true,
                                      tabAlignment: TabAlignment.center,
                                      labelColor: FlutterFlowTheme.of(
                                        context,
                                      ).primaryText,
                                      unselectedLabelColor: FlutterFlowTheme.of(
                                        context,
                                      ).secondaryText,
                                      labelStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.montserrat(
                                              fontWeight: FlutterFlowTheme.of(
                                                context,
                                              ).titleSmall.fontWeight,
                                              fontStyle: FlutterFlowTheme.of(
                                                context,
                                              ).titleSmall.fontStyle,
                                            ),
                                            letterSpacing: 0.0,
                                            fontWeight: FlutterFlowTheme.of(
                                              context,
                                            ).titleSmall.fontWeight,
                                            fontStyle: FlutterFlowTheme.of(
                                              context,
                                            ).titleSmall.fontStyle,
                                          ),
                                      unselectedLabelStyle: TextStyle(),
                                      indicatorColor: Color(0xFF111111),
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                        16,
                                        4,
                                        4,
                                        4,
                                      ),
                                      tabs: [
                                        Tab(
                                          text: 'Trending',
                                          icon: Icon(
                                            Icons
                                                .local_fire_department_outlined,
                                            size: 24,
                                          ),
                                        ),
                                        Tab(
                                          text: 'Sailing Yachts',
                                          icon: Icon(FFIcons.kbeach, size: 24),
                                        ),
                                        Tab(
                                          text: 'Bombay Yachts',
                                          icon: Icon(
                                            Icons.sailing_outlined,
                                            size: 24,
                                          ),
                                        ),
                                        Tab(
                                          text: 'Goa Yachts',
                                          icon: Icon(FFIcons.kpool, size: 24),
                                        ),
                                      ],
                                      controller: _model.tabBarController,
                                      onTap: (i) async {
                                        [
                                          () async {},
                                          () async {},
                                          () async {},
                                          () async {},
                                        ][i]();
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: TabBarView(
                                      controller: _model.tabBarController,
                                      children: [
                                        KeepAliveWidgetWrapper(
                                          builder: (context) => Visibility(
                                            visible: responsiveVisibility(
                                              context: context,
                                              tabletLandscape: false,
                                              desktop: false,
                                            ),
                                            child: ListView(
                                              padding: EdgeInsets.zero,
                                              shrinkWrap: true,
                                              scrollDirection: Axis.vertical,
                                              children: [
                                                Padding(
                                                  padding:
                                                      EdgeInsetsDirectional.fromSTEB(
                                                        0,
                                                        0,
                                                        0,
                                                        15,
                                                      ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional.fromSTEB(
                                                              12,
                                                              12,
                                                              0,
                                                              0,
                                                            ),
                                                        child: Text(
                                                          'Luxury Awaits',
                                                          style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                            font: GoogleFonts.montserrat(
                                                              fontWeight:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .headlineMedium
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .headlineMedium
                                                                      .fontStyle,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                      context,
                                                                    )
                                                                    .headlineMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                      context,
                                                                    )
                                                                    .headlineMedium
                                                                    .fontStyle,
                                                          ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional.fromSTEB(
                                                              0,
                                                              12,
                                                              12,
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
                                                            context.pushNamed(
                                                              UserprofileWidget
                                                                  .routeName,
                                                            );
                                                          },
                                                          child: Text(
                                                            'See All',
                                                            style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                              font: GoogleFonts.montserrat(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .headlineMedium
                                                                        .fontStyle,
                                                              ),
                                                              color: Color(
                                                                0xFF0066FF,
                                                              ),
                                                              fontSize: 14,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .headlineMedium
                                                                      .fontStyle,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                if (responsiveVisibility(
                                                  context: context,
                                                  tabletLandscape: false,
                                                  desktop: false,
                                                ))
                                                  ClipRRect(
                                                    child: Container(
                                                      height: 329.9,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                              context,
                                                            ).secondaryBackground,
                                                      ),
                                                      alignment:
                                                          AlignmentDirectional(
                                                            -1,
                                                            0,
                                                          ),
                                                      child: Visibility(
                                                        visible:
                                                            responsiveVisibility(
                                                              context: context,
                                                              tabletLandscape:
                                                                  false,
                                                              desktop: false,
                                                            ),
                                                        child: ListView(
                                                          padding:
                                                              EdgeInsets.zero,
                                                          shrinkWrap: true,
                                                          scrollDirection:
                                                              Axis.horizontal,
                                                          children: [
                                                            if (responsiveVisibility(
                                                              context: context,
                                                              tabletLandscape:
                                                                  false,
                                                              desktop: false,
                                                            ))
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional.fromSTEB(
                                                                      10,
                                                                      0,
                                                                      0,
                                                                      0,
                                                                    ),
                                                                child: Container(
                                                                  width: 413.4,
                                                                  height: 100,
                                                                  decoration: BoxDecoration(
                                                                    color: FlutterFlowTheme.of(
                                                                      context,
                                                                    ).secondaryBackground,
                                                                  ),
                                                                  child: Visibility(
                                                                    visible: responsiveVisibility(
                                                                      context:
                                                                          context,
                                                                      tabletLandscape:
                                                                          false,
                                                                      desktop:
                                                                          false,
                                                                    ),
                                                                    child: Container(
                                                                      width: double
                                                                          .infinity,
                                                                      height: double
                                                                          .infinity,
                                                                      child: Stack(
                                                                        children: [
                                                                          if (responsiveVisibility(
                                                                            context:
                                                                                context,
                                                                            tabletLandscape:
                                                                                false,
                                                                            desktop:
                                                                                false,
                                                                          ))
                                                                            Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(
                                                                                0,
                                                                                0,
                                                                                1,
                                                                                0,
                                                                              ),
                                                                              child: Container(
                                                                                width: double.infinity,
                                                                                decoration: BoxDecoration(
                                                                                  boxShadow: [
                                                                                    BoxShadow(
                                                                                      blurRadius: 10,
                                                                                      color: Colors.white,
                                                                                      offset: Offset(
                                                                                        0,
                                                                                        4,
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                  gradient: LinearGradient(
                                                                                    colors: [
                                                                                      Color(
                                                                                        0x00000022,
                                                                                      ),
                                                                                      Color(
                                                                                        0x00000055,
                                                                                      ),
                                                                                    ],
                                                                                    stops: [
                                                                                      0,
                                                                                      1,
                                                                                    ],
                                                                                    begin: AlignmentDirectional(
                                                                                      0,
                                                                                      -1,
                                                                                    ),
                                                                                    end: AlignmentDirectional(
                                                                                      0,
                                                                                      1,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                                child: ClipRRect(
                                                                                  borderRadius: BorderRadius.circular(
                                                                                    8,
                                                                                  ),
                                                                                  child: Image.asset(
                                                                                    'assets/images/pexels-aldiq-3642683.jpg',
                                                                                    width: 290,
                                                                                    height: 600,
                                                                                    fit: BoxFit.cover,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          Align(
                                                                            alignment: AlignmentDirectional(
                                                                              -0.61,
                                                                              0.31,
                                                                            ),
                                                                            child: Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(
                                                                                0,
                                                                                0,
                                                                                95,
                                                                                0,
                                                                              ),
                                                                              child: Text(
                                                                                'Sail Through Paradise',
                                                                                style:
                                                                                    FlutterFlowTheme.of(
                                                                                      context,
                                                                                    ).displayMedium.override(
                                                                                      font: GoogleFonts.montserrat(
                                                                                        fontWeight: FontWeight.w800,
                                                                                        fontStyle: FlutterFlowTheme.of(
                                                                                          context,
                                                                                        ).displayMedium.fontStyle,
                                                                                      ),
                                                                                      color: Colors.white,
                                                                                      fontSize: 20,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w800,
                                                                                      fontStyle: FlutterFlowTheme.of(
                                                                                        context,
                                                                                      ).displayMedium.fontStyle,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Align(
                                                                            alignment: AlignmentDirectional(
                                                                              -1.03,
                                                                              0.56,
                                                                            ),
                                                                            child: Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(
                                                                                18,
                                                                                0,
                                                                                105,
                                                                                0,
                                                                              ),
                                                                              child: Text(
                                                                                'Luxury Flows best on \nquiet waters...',
                                                                                textAlign: TextAlign.start,
                                                                                style:
                                                                                    FlutterFlowTheme.of(
                                                                                      context,
                                                                                    ).bodyMedium.override(
                                                                                      fontFamily: 'SFPRO',
                                                                                      color: Colors.white,
                                                                                      fontSize: 16,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.bold,
                                                                                    ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Align(
                                                                            alignment: AlignmentDirectional(
                                                                              -0.58,
                                                                              0.9,
                                                                            ),
                                                                            child: Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(
                                                                                0,
                                                                                0,
                                                                                235,
                                                                                0,
                                                                              ),
                                                                              child: FFButtonWidget(
                                                                                onPressed: () async {
                                                                                  safeSetState(
                                                                                    () {
                                                                                      _model.tabBarController!.animateTo(
                                                                                        2,
                                                                                        duration: Duration(
                                                                                          milliseconds: 300,
                                                                                        ),
                                                                                        curve: Curves.ease,
                                                                                      );
                                                                                    },
                                                                                  );
                                                                                },
                                                                                text: 'Explore',
                                                                                options: FFButtonOptions(
                                                                                  width: 110,
                                                                                  height: 40,
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(
                                                                                    0,
                                                                                    0,
                                                                                    16,
                                                                                    0,
                                                                                  ),
                                                                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                                                                    0,
                                                                                    0,
                                                                                    0,
                                                                                    0,
                                                                                  ),
                                                                                  color: Color(
                                                                                    0xFFF3F2F8,
                                                                                  ),
                                                                                  textStyle:
                                                                                      FlutterFlowTheme.of(
                                                                                        context,
                                                                                      ).titleSmall.override(
                                                                                        font: GoogleFonts.montserrat(
                                                                                          fontWeight: FontWeight.w600,
                                                                                          fontStyle: FlutterFlowTheme.of(
                                                                                            context,
                                                                                          ).titleSmall.fontStyle,
                                                                                        ),
                                                                                        color: Color(
                                                                                          0xFF0A0909,
                                                                                        ),
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.w600,
                                                                                        fontStyle: FlutterFlowTheme.of(
                                                                                          context,
                                                                                        ).titleSmall.fontStyle,
                                                                                        shadows: [
                                                                                          Shadow(
                                                                                            color: FlutterFlowTheme.of(
                                                                                              context,
                                                                                            ).secondaryText,
                                                                                            offset: Offset(
                                                                                              2.0,
                                                                                              2.0,
                                                                                            ),
                                                                                            blurRadius: 6.0,
                                                                                          ),
                                                                                        ],
                                                                                      ),
                                                                                  elevation: 0,
                                                                                  borderRadius: BorderRadius.circular(
                                                                                    10,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Align(
                                                                            alignment: AlignmentDirectional(
                                                                              -0.22,
                                                                              0.85,
                                                                            ),
                                                                            child: Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(
                                                                                0,
                                                                                0,
                                                                                151,
                                                                                3,
                                                                              ),
                                                                              child: Icon(
                                                                                FFIcons.kbeach,
                                                                                color: FlutterFlowTheme.of(
                                                                                  context,
                                                                                ).accent4,
                                                                                size: 15,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                Padding(
                                                  padding:
                                                      EdgeInsetsDirectional.fromSTEB(
                                                        0,
                                                        15,
                                                        0,
                                                        15,
                                                      ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional.fromSTEB(
                                                              12,
                                                              12,
                                                              0,
                                                              0,
                                                            ),
                                                        child: Text(
                                                          'Explore Charter Options',
                                                          style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                            font: GoogleFonts.montserrat(
                                                              fontWeight:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .headlineMedium
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .headlineMedium
                                                                      .fontStyle,
                                                            ),
                                                            color: Color(
                                                              0xFF0D0D0D,
                                                            ),
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FlutterFlowTheme.of(
                                                                      context,
                                                                    )
                                                                    .headlineMedium
                                                                    .fontWeight,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                      context,
                                                                    )
                                                                    .headlineMedium
                                                                    .fontStyle,
                                                          ),
                                                        ),
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional.fromSTEB(
                                                              0,
                                                              12,
                                                              12,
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
                                                            context.pushNamed(
                                                              TripsWidget
                                                                  .routeName,
                                                            );
                                                          },
                                                          child: Text(
                                                            'See All',
                                                            style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                              font: GoogleFonts.montserrat(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .headlineMedium
                                                                        .fontStyle,
                                                              ),
                                                              color: Color(
                                                                0xFF0066FF,
                                                              ),
                                                              fontSize: 14,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .headlineMedium
                                                                      .fontStyle,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Padding(
                                                  padding: EdgeInsets.all(4),
                                                  child: Container(
                                                    width: 100,
                                                    height: 151.6,
                                                    decoration: BoxDecoration(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).secondaryBackground,
                                                    ),
                                                    child: Stack(
                                                      children: [
                                                        SingleChildScrollView(
                                                          scrollDirection:
                                                              Axis.horizontal,
                                                          child: Row(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .max,
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional.fromSTEB(
                                                                      10,
                                                                      0,
                                                                      0,
                                                                      0,
                                                                    ),
                                                                child: Card(
                                                                  clipBehavior:
                                                                      Clip.antiAliasWithSaveLayer,
                                                                  color: FlutterFlowTheme.of(
                                                                    context,
                                                                  ).secondaryBackground,
                                                                  elevation: 0,
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          8,
                                                                        ),
                                                                  ),
                                                                  child: InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap: () async {
                                                                      safeSetState(() {
                                                                        _model.tabBarController!.animateTo(
                                                                          2,
                                                                          duration: Duration(
                                                                            milliseconds:
                                                                                300,
                                                                          ),
                                                                          curve:
                                                                              Curves.ease,
                                                                        );
                                                                      });
                                                                    },
                                                                    child: ClipRRect(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            12,
                                                                          ),
                                                                      child: Image.network(
                                                                        'https://images.unsplash.com/photo-1653299352155-19a2ef929033?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwyM3x8YmFuZHJhJTIwc2VhJTIwbGlua3xlbnwwfHx8fDE3NjY4MzA0Nzh8MA&ixlib=rb-4.1.0&q=80&w=1080',
                                                                        width:
                                                                            166.22,
                                                                        height:
                                                                            102.8,
                                                                        fit: BoxFit
                                                                            .cover,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional.fromSTEB(
                                                                      15,
                                                                      0,
                                                                      0,
                                                                      0,
                                                                    ),
                                                                child: Card(
                                                                  clipBehavior:
                                                                      Clip.antiAliasWithSaveLayer,
                                                                  color: FlutterFlowTheme.of(
                                                                    context,
                                                                  ).secondaryBackground,
                                                                  elevation: 0,
                                                                  shape: RoundedRectangleBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          8,
                                                                        ),
                                                                  ),
                                                                  child: InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap: () async {
                                                                      context.pushNamed(
                                                                        TripsWidget
                                                                            .routeName,
                                                                      );
                                                                    },
                                                                    child: ClipRRect(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            12,
                                                                          ),
                                                                      child: Image.network(
                                                                        'https://images.unsplash.com/photo-1663848018507-accf7c6a2ebb?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHNlYXJjaHwxM3x8Z29hJTIwYmVhY2h8ZW58MHx8fHwxNzY2NzU1ODk5fDA&ixlib=rb-4.1.0&q=80&w=1080',
                                                                        width:
                                                                            166.2,
                                                                        height:
                                                                            102.8,
                                                                        fit: BoxFit
                                                                            .cover,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                -0.78,
                                                                0.65,
                                                              ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional.fromSTEB(
                                                                  25,
                                                                  15,
                                                                  0,
                                                                  0,
                                                                ),
                                                            child: Text(
                                                              'Bombay',
                                                              style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                font: GoogleFonts.montserrat(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).bodyLarge.fontStyle,
                                                                ),
                                                                color: Color(
                                                                  0xFF1A1A1A,
                                                                ),
                                                                fontSize: 16,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .bodyLarge
                                                                        .fontStyle,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                0.36,
                                                                0.66,
                                                              ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional.fromSTEB(
                                                                  68,
                                                                  15,
                                                                  0,
                                                                  0,
                                                                ),
                                                            child: Text(
                                                              'Goa',
                                                              style: FlutterFlowTheme.of(context).bodyLarge.override(
                                                                font: GoogleFonts.montserrat(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).bodyLarge.fontStyle,
                                                                ),
                                                                color: Color(
                                                                  0xFF1A1A1A,
                                                                ),
                                                                fontSize: 16,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .bodyLarge
                                                                        .fontStyle,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: 100,
                                                  height: 267.88,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                      context,
                                                    ).secondaryBackground,
                                                  ),
                                                  child: Stack(
                                                    children: [
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                              -0.89,
                                                              -0.86,
                                                            ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional.fromSTEB(
                                                                12,
                                                                12,
                                                                0,
                                                                12,
                                                              ),
                                                          child: Text(
                                                            'Waiting for countries to open?',
                                                            style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                              font: GoogleFonts.montserrat(
                                                                fontWeight:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .headlineMedium
                                                                        .fontWeight,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .headlineMedium
                                                                        .fontStyle,
                                                              ),
                                                              color: Color(
                                                                0xFF030303,
                                                              ),
                                                              letterSpacing:
                                                                  0.2,
                                                              fontWeight:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .headlineMedium
                                                                      .fontWeight,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .headlineMedium
                                                                      .fontStyle,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                              -0.72,
                                                              -0.56,
                                                            ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional.fromSTEB(
                                                                15,
                                                                28,
                                                                0,
                                                                0,
                                                              ),
                                                          child: Text(
                                                            'Subscribe to be notified of the restrictionsin the countries you are interested in. ',
                                                            style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                              font: GoogleFonts.montserrat(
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
                                                              color: Color(
                                                                0xFF6B7280,
                                                              ),
                                                              fontSize: 13,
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
                                                              lineHeight: 1.3,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                              0.05,
                                                              0.14,
                                                            ),
                                                        child: FFButtonWidget(
                                                          onPressed: () async {
                                                            context.pushNamed(
                                                              TripsWidget
                                                                  .routeName,
                                                            );
                                                          },
                                                          text:
                                                              'Choose Destinations',
                                                          options: FFButtonOptions(
                                                            width: 343,
                                                            height: 48,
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
                                                            color: Colors.white,
                                                            textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                              font: GoogleFonts.montserrat(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .titleSmall
                                                                        .fontStyle,
                                                              ),
                                                              color: Color(
                                                                0xFF111827,
                                                              ),
                                                              fontSize: 14,
                                                              letterSpacing:
                                                                  0.2,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .titleSmall
                                                                      .fontStyle,
                                                              shadows: [
                                                                Shadow(
                                                                  color: Color(
                                                                    0x0000000A,
                                                                  ),
                                                                  offset:
                                                                      Offset(
                                                                        0.0,
                                                                        1.0,
                                                                      ),
                                                                  blurRadius:
                                                                      4.0,
                                                                ),
                                                              ],
                                                            ),
                                                            elevation: 0,
                                                            borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                    0xFFD1D5DB,
                                                                  ),
                                                                  width: 1,
                                                                ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  12,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                              0.05,
                                                              0.82,
                                                            ),
                                                        child: FFButtonWidget(
                                                          onPressed: () async {
                                                            context.pushNamed(
                                                              TripsWidget
                                                                  .routeName,
                                                            );
                                                          },
                                                          text:
                                                              'Tell me about new opened states',
                                                          options: FFButtonOptions(
                                                            width: 343,
                                                            height: 48,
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
                                                            color: Colors.white,
                                                            textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                                                              font: GoogleFonts.montserrat(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w500,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .titleSmall
                                                                        .fontStyle,
                                                              ),
                                                              color: Color(
                                                                0xFF111827,
                                                              ),
                                                              fontSize: 14,
                                                              letterSpacing:
                                                                  0.2,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              fontStyle:
                                                                  FlutterFlowTheme.of(
                                                                        context,
                                                                      )
                                                                      .titleSmall
                                                                      .fontStyle,
                                                              shadows: [
                                                                Shadow(
                                                                  color: Color(
                                                                    0x0000000A,
                                                                  ),
                                                                  offset:
                                                                      Offset(
                                                                        0.0,
                                                                        1.0,
                                                                      ),
                                                                  blurRadius:
                                                                      4.0,
                                                                ),
                                                              ],
                                                            ),
                                                            elevation: 0,
                                                            borderSide:
                                                                BorderSide(
                                                                  color: Color(
                                                                    0xFFD1D5DB,
                                                                  ),
                                                                  width: 1,
                                                                ),
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  12,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                      Align(
                                                        alignment:
                                                            AlignmentDirectional(
                                                              -0.45,
                                                              0.12,
                                                            ),
                                                        child: Padding(
                                                          padding:
                                                              EdgeInsetsDirectional.fromSTEB(
                                                                0,
                                                                0,
                                                                65,
                                                                0,
                                                              ),
                                                          child: Icon(
                                                            Icons.location_pin,
                                                            color:
                                                                FlutterFlowTheme.of(
                                                                  context,
                                                                ).primaryText,
                                                            size: 18,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      EdgeInsetsDirectional.fromSTEB(
                                                        12,
                                                        0,
                                                        12,
                                                        16,
                                                      ),
                                                  child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16,
                                                        ),
                                                    child: Container(
                                                      width: 100,
                                                      height: 790,
                                                      decoration: BoxDecoration(
                                                        color:
                                                            FlutterFlowTheme.of(
                                                              context,
                                                            ).secondaryBackground,
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              16,
                                                            ),
                                                      ),
                                                      child: Stack(
                                                        children: [
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional.fromSTEB(
                                                                  0,
                                                                  15,
                                                                  0,
                                                                  15,
                                                                ),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Padding(
                                                                  padding:
                                                                      EdgeInsetsDirectional.fromSTEB(
                                                                        12,
                                                                        12,
                                                                        0,
                                                                        0,
                                                                      ),
                                                                  child: Text(
                                                                    'Challenges & Insites',
                                                                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                      font: GoogleFonts.montserrat(
                                                                        fontWeight: FlutterFlowTheme.of(
                                                                          context,
                                                                        ).headlineMedium.fontWeight,
                                                                        fontStyle: FlutterFlowTheme.of(
                                                                          context,
                                                                        ).headlineMedium.fontStyle,
                                                                      ),
                                                                      color: Color(
                                                                        0xFF0D0D0D,
                                                                      ),
                                                                      letterSpacing:
                                                                          0.0,
                                                                      fontWeight: FlutterFlowTheme.of(
                                                                        context,
                                                                      ).headlineMedium.fontWeight,
                                                                      fontStyle: FlutterFlowTheme.of(
                                                                        context,
                                                                      ).headlineMedium.fontStyle,
                                                                    ),
                                                                  ),
                                                                ),
                                                                Padding(
                                                                  padding:
                                                                      EdgeInsetsDirectional.fromSTEB(
                                                                        0,
                                                                        12,
                                                                        12,
                                                                        0,
                                                                      ),
                                                                  child: InkWell(
                                                                    splashColor:
                                                                        Colors
                                                                            .transparent,
                                                                    focusColor:
                                                                        Colors
                                                                            .transparent,
                                                                    hoverColor:
                                                                        Colors
                                                                            .transparent,
                                                                    highlightColor:
                                                                        Colors
                                                                            .transparent,
                                                                    onTap: () async {
                                                                      context.pushNamed(
                                                                        TripsWidget
                                                                            .routeName,
                                                                      );
                                                                    },
                                                                    child: Text(
                                                                      'See All',
                                                                      style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                        font: GoogleFonts.montserrat(
                                                                          fontWeight:
                                                                              FontWeight.w500,
                                                                          fontStyle: FlutterFlowTheme.of(
                                                                            context,
                                                                          ).headlineMedium.fontStyle,
                                                                        ),
                                                                        color: Color(
                                                                          0xFF0066FF,
                                                                        ),
                                                                        fontSize:
                                                                            14,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontStyle: FlutterFlowTheme.of(
                                                                          context,
                                                                        ).headlineMedium.fontStyle,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                  0.05,
                                                                  -0.73,
                                                                ),
                                                            child: Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional.fromSTEB(
                                                                    0,
                                                                    15,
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
                                                                highlightColor:
                                                                    Colors
                                                                        .transparent,
                                                                onTap: () async {
                                                                  safeSetState(() {
                                                                    _model.tabBarController!.animateTo(
                                                                      2,
                                                                      duration: Duration(
                                                                        milliseconds:
                                                                            300,
                                                                      ),
                                                                      curve: Curves
                                                                          .ease,
                                                                    );
                                                                  });
                                                                },
                                                                child: ClipRRect(
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        12,
                                                                      ),
                                                                  child: Image.asset(
                                                                    'assets/images/ship_imres.jpg',
                                                                    width: 343,
                                                                    height: 344,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                  0,
                                                                  0.93,
                                                                ),
                                                            child: InkWell(
                                                              splashColor: Colors
                                                                  .transparent,
                                                              focusColor: Colors
                                                                  .transparent,
                                                              hoverColor: Colors
                                                                  .transparent,
                                                              highlightColor:
                                                                  Colors
                                                                      .transparent,
                                                              onTap: () async {
                                                                safeSetState(() {
                                                                  _model.tabBarController!.animateTo(
                                                                    2,
                                                                    duration: Duration(
                                                                      milliseconds:
                                                                          300,
                                                                    ),
                                                                    curve: Curves
                                                                        .ease,
                                                                  );
                                                                });
                                                              },
                                                              child: ClipRRect(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      12,
                                                                    ),
                                                                child: Image.asset(
                                                                  'assets/images/pexels-aldiq-3642683.jpg',
                                                                  width: 343,
                                                                  height: 344,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                  -0.78,
                                                                  -0.1,
                                                                ),
                                                            child: Text(
                                                              'Where This Is Just \nAnother Day ',
                                                              style: FlutterFlowTheme.of(context).headlineLarge.override(
                                                                font: GoogleFonts.montserrat(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w800,
                                                                  fontStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).headlineLarge.fontStyle,
                                                                ),
                                                                color: Color(
                                                                  0xFFF8F7F7,
                                                                ),
                                                                fontSize: 20,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .headlineLarge
                                                                        .fontStyle,
                                                              ),
                                                            ),
                                                          ),
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                  -0.6,
                                                                  0,
                                                                ),
                                                            child: Text(
                                                              'For most it’s a holiday - for us, it’s reality',
                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                font: GoogleFonts.montserrat(
                                                                  fontWeight:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).bodyMedium.fontWeight,
                                                                  fontStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).bodyMedium.fontStyle,
                                                                ),
                                                                color: Color(
                                                                  0xFFF8F7F7,
                                                                ),
                                                                fontSize: 13,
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
                                                          ),
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                  -0.74,
                                                                  0.81,
                                                                ),
                                                            child: Text(
                                                              'My reality looks like a \nholiday to most people.',
                                                              style: FlutterFlowTheme.of(context).headlineLarge.override(
                                                                font: GoogleFonts.montserrat(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w800,
                                                                  fontStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).headlineLarge.fontStyle,
                                                                ),
                                                                color: Color(
                                                                  0xFFF3F5F7,
                                                                ),
                                                                fontSize: 20,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w800,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .headlineLarge
                                                                        .fontStyle,
                                                              ),
                                                            ),
                                                          ),
                                                          Align(
                                                            alignment:
                                                                AlignmentDirectional(
                                                                  -0.75,
                                                                  0.91,
                                                                ),
                                                            child: Text(
                                                              'When everyday moments feel like a\n luxury escape',
                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                font: GoogleFonts.montserrat(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).bodyMedium.fontStyle,
                                                                ),
                                                                color: Color(
                                                                  0xFFF8F7F7,
                                                                ),
                                                                fontSize: 13,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Container(
                                                  width: 100,
                                                  height: 100,
                                                  decoration: BoxDecoration(
                                                    color: FlutterFlowTheme.of(
                                                      context,
                                                    ).secondaryBackground,
                                                  ),
                                                  child: Container(
                                                    height: 50,
                                                    child: Stack(
                                                      children: [
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                -0.98,
                                                                -0.89,
                                                              ),
                                                          child: Padding(
                                                            padding:
                                                                EdgeInsetsDirectional.fromSTEB(
                                                                  12,
                                                                  0,
                                                                  0,
                                                                  0,
                                                                ),
                                                            child: Text(
                                                              'Support',
                                                              style: FlutterFlowTheme.of(context).headlineMedium.override(
                                                                font: GoogleFonts.montserrat(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  fontStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).headlineMedium.fontStyle,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .headlineMedium
                                                                        .fontStyle,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                -0.89,
                                                                0.36,
                                                              ),
                                                          child: InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              context.pushNamed(
                                                                TermsandcondWidget
                                                                    .routeName,
                                                              );
                                                            },
                                                            child: Text(
                                                              'Terms and Condtions',
                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                font: GoogleFonts.montserrat(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).bodyMedium.fontStyle,
                                                                ),
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 14,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                -0.89,
                                                                -0.22,
                                                              ),
                                                          child: InkWell(
                                                            splashColor: Colors
                                                                .transparent,
                                                            focusColor: Colors
                                                                .transparent,
                                                            hoverColor: Colors
                                                                .transparent,
                                                            highlightColor:
                                                                Colors
                                                                    .transparent,
                                                            onTap: () async {
                                                              context.pushNamed(
                                                                TermsandprivacyWidget
                                                                    .routeName,
                                                              );
                                                            },
                                                            child: Text(
                                                              'Privacy Policies',
                                                              style: FlutterFlowTheme.of(context).bodyMedium.override(
                                                                font: GoogleFonts.montserrat(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .normal,
                                                                  fontStyle:
                                                                      FlutterFlowTheme.of(
                                                                        context,
                                                                      ).bodyMedium.fontStyle,
                                                                ),
                                                                color: Colors
                                                                    .black,
                                                                fontSize: 14,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .normal,
                                                                fontStyle:
                                                                    FlutterFlowTheme.of(
                                                                          context,
                                                                        )
                                                                        .bodyMedium
                                                                        .fontStyle,
                                                              ),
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
                                        ),
                                        KeepAliveWidgetWrapper(
                                          builder: (context) => wrapWithModel(
                                            model: _model.catModel,
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: CatWidget(),
                                          ),
                                        ),
                                        KeepAliveWidgetWrapper(
                                          builder: (context) => Column(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Container(
                                                width: 397.8,
                                                height: 99.19,
                                                decoration: BoxDecoration(
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).secondaryBackground,
                                                ),
                                                child: FlutterFlowChoiceChips(
                                                  options: [
                                                    ChipData(
                                                      'All',
                                                      Icons
                                                          .directions_boat_filled_outlined,
                                                    ),
                                                    ChipData(
                                                      'Sailing',
                                                      FFIcons.ksailboat2,
                                                    ),
                                                    ChipData(
                                                      'Mumbai to Elephanta',
                                                      Icons.sailing_outlined,
                                                    ),
                                                    ChipData(
                                                      'Elephanta to Mumbai',
                                                      Icons.directions_boat_outlined,
                                                    ),
                                                    ChipData(
                                                      'Mumbai to Mandwa',
                                                      Icons
                                                          .travel_explore_outlined,
                                                    ),
                                                    ChipData(
                                                      'Mandwa to Mumbai',
                                                      Icons.waves,
                                                    ),
                                                  ],
                                                  onChanged: (val) async {
                                                    safeSetState(
                                                      () =>
                                                          _model.choiceChipsValue =
                                                              val?.firstOrNull,
                                                    );
                                                    _model.selectedRouteFilter =
                                                        _model
                                                            .choiceChipsValue!;
                                                    safeSetState(() {});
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
                                                    iconSize: 14,
                                                    elevation: 0,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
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
                                                    iconSize: 14,
                                                    elevation: 0,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                  ),
                                                  chipSpacing: 8,
                                                  rowSpacing: 6,
                                                  multiselect: false,
                                                  initialized:
                                                      _model.choiceChipsValue !=
                                                      null,
                                                  alignment:
                                                      WrapAlignment.start,
                                                  controller:
                                                      _model.choiceChipsValueController ??=
                                                          FormFieldController<
                                                            List<String>
                                                          >([
                                                            _model
                                                                .selectedRouteFilter,
                                                          ]),
                                                  wrapped: true,
                                                ),
                                              ),
                                              if (_model.selectedRouteFilter ==
                                                  'All')
                                                Expanded(
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0,
                                                          0,
                                                          0,
                                                          10,
                                                        ),
                                                    child: StreamBuilder<List<YachtsRecord>>(
                                                      stream: queryYachtsRecord(
                                                        queryBuilder:
                                                            (
                                                              yachtsRecord,
                                                            ) => yachtsRecord
                                                                .where(
                                                                  'yloc',
                                                                  isEqualTo: _model
                                                                      .ssbombay,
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
                                                                color:
                                                                    FlutterFlowTheme.of(
                                                                      context,
                                                                    ).primary,
                                                                size: 50,
                                                              ),
                                                            ),
                                                          );
                                                        }
                                                        List<YachtsRecord>
                                                        listViewYachtsRecordList =
                                                            snapshot.data!;

                                                        return ListView.separated(
                                                          padding:
                                                              EdgeInsets.zero,
                                                          primary: false,
                                                          shrinkWrap: true,
                                                          scrollDirection:
                                                              Axis.vertical,
                                                          itemCount:
                                                              listViewYachtsRecordList
                                                                  .length,
                                                          separatorBuilder:
                                                              (_, __) =>
                                                                  SizedBox(
                                                                    height: 10,
                                                                  ),
                                                          itemBuilder:
                                                              (
                                                                context,
                                                                listViewIndex,
                                                              ) {
                                                                final listViewYachtsRecord =
                                                                    listViewYachtsRecordList[listViewIndex];
                                                                return Padding(
                                                                  padding:
                                                                      EdgeInsetsDirectional.fromSTEB(
                                                                        12,
                                                                        12,
                                                                        12,
                                                                        12,
                                                                      ),
                                                                  child: Row(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .max,
                                                                    children: [
                                                                      ClipRRect(
                                                                        borderRadius: BorderRadius.only(
                                                                          topLeft: Radius.circular(
                                                                            12,
                                                                          ),
                                                                        ),
                                                                        child: Container(
                                                                          width:
                                                                              110,
                                                                          height:
                                                                              110,
                                                                          decoration: BoxDecoration(
                                                                            borderRadius: BorderRadius.only(
                                                                              topLeft: Radius.circular(
                                                                                12,
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          child: Stack(
                                                                            children: [
                                                                              Builder(
                                                                                builder:
                                                                                    (
                                                                                      context,
                                                                                    ) {
                                                                                      final kin = listViewYachtsRecord.ok
                                                                                          .toList()
                                                                                          .take(
                                                                                            1,
                                                                                          )
                                                                                          .toList();

                                                                                      return ListView.builder(
                                                                                        padding: EdgeInsets.zero,
                                                                                        shrinkWrap: true,
                                                                                        scrollDirection: Axis.vertical,
                                                                                        itemCount: kin.length,
                                                                                        itemBuilder:
                                                                                            (
                                                                                              context,
                                                                                              kinIndex,
                                                                                            ) {
                                                                                              final kinItem = kin[kinIndex];
                                                                                              return ClipRRect(
                                                                                                borderRadius: BorderRadius.circular(
                                                                                                  16,
                                                                                                ),
                                                                                                child: Image.network(
                                                                                                  kinItem,
                                                                                                  width: 100,
                                                                                                  height: 100,
                                                                                                  fit: BoxFit.cover,
                                                                                                  alignment: Alignment(
                                                                                                    0,
                                                                                                    0,
                                                                                                  ),
                                                                                                ),
                                                                                              );
                                                                                            },
                                                                                      );
                                                                                    },
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Flexible(
                                                                        child: Padding(
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                            12,
                                                                            0,
                                                                            8,
                                                                            0,
                                                                          ),
                                                                          child: Container(
                                                                            constraints: BoxConstraints(
                                                                              maxWidth: double.infinity,
                                                                            ),
                                                                            decoration:
                                                                                BoxDecoration(),
                                                                            child: Padding(
                                                                              padding: EdgeInsetsDirectional.fromSTEB(
                                                                                12,
                                                                                0,
                                                                                0,
                                                                                0,
                                                                              ),
                                                                              child: Column(
                                                                                mainAxisSize: MainAxisSize.min,
                                                                                mainAxisAlignment: MainAxisAlignment.start,
                                                                                children:
                                                                                    [
                                                                                      Padding(
                                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                                          0,
                                                                                          0,
                                                                                          0,
                                                                                          6,
                                                                                        ),
                                                                                        child: Text(
                                                                                          valueOrDefault<
                                                                                            String
                                                                                          >(
                                                                                            functions.capitalizeWords(
                                                                                              listViewYachtsRecord.yname,
                                                                                            ),
                                                                                            'Yacht',
                                                                                          ),
                                                                                          textAlign: TextAlign.start,
                                                                                          maxLines: 1,
                                                                                          style:
                                                                                              FlutterFlowTheme.of(
                                                                                                context,
                                                                                              ).headlineSmall.override(
                                                                                                fontFamily: 'SFPRO',
                                                                                                color: Color(
                                                                                                  0xFF1A1A1A,
                                                                                                ),
                                                                                                fontSize: 16,
                                                                                                letterSpacing: 0,
                                                                                                fontWeight: FontWeight.w600,
                                                                                                shadows: [
                                                                                                  Shadow(
                                                                                                    color: Color(
                                                                                                      0x26000000,
                                                                                                    ),
                                                                                                    offset: Offset(
                                                                                                      0.0,
                                                                                                      1.0,
                                                                                                    ),
                                                                                                    blurRadius: 2.0,
                                                                                                  ),
                                                                                                ],
                                                                                              ),
                                                                                          overflow: TextOverflow.clip,
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                                          0,
                                                                                          0,
                                                                                          0,
                                                                                          4,
                                                                                        ),
                                                                                        child: Text(
                                                                                          '₹${valueOrDefault<String>(listViewYachtsRecord.routess.firstOrNull?.price?.toString(), 'price')}/ day',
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
                                                                                                fontWeight: FontWeight.w500,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                                          0,
                                                                                          0,
                                                                                          0,
                                                                                          4,
                                                                                        ),
                                                                                        child: Text(
                                                                                          'Route - ${valueOrDefault<String>(listViewYachtsRecord.routess.firstOrNull?.route, 'route')}',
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
                                                                                                fontWeight: FontWeight.w500,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding: EdgeInsetsDirectional.fromSTEB(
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
                                                                                                fontWeight: FontWeight.normal,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                      Align(
                                                                                        alignment: AlignmentDirectional(
                                                                                          0,
                                                                                          0,
                                                                                        ),
                                                                                        child: FFButtonWidget(
                                                                                          onPressed: () async {
                                                                                            context.pushNamed(
                                                                                              YachtbookingWidget.routeName,
                                                                                              queryParameters: {
                                                                                                'image': serializeParam(
                                                                                                  listViewYachtsRecord.yimg,
                                                                                                  ParamType.String,
                                                                                                ),
                                                                                                'description': serializeParam(
                                                                                                  listViewYachtsRecord.ydesc,
                                                                                                  ParamType.String,
                                                                                                ),
                                                                                                'price': serializeParam(
                                                                                                  listViewYachtsRecord.yprice,
                                                                                                  ParamType.int,
                                                                                                ),
                                                                                                'yref': serializeParam(
                                                                                                  listViewYachtsRecord.reference,
                                                                                                  ParamType.DocumentReference,
                                                                                                ),
                                                                                              }.withoutNulls,
                                                                                            );
                                                                                          },
                                                                                          text: 'Book Now',
                                                                                          options: FFButtonOptions(
                                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                                              16,
                                                                                              0,
                                                                                              16,
                                                                                              0,
                                                                                            ),
                                                                                            iconPadding: EdgeInsetsDirectional.fromSTEB(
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
                                                                                            borderRadius: BorderRadius.circular(
                                                                                              8,
                                                                                            ),
                                                                                          ),
                                                                                        ),
                                                                                      ),
                                                                                      Padding(
                                                                                        padding: EdgeInsetsDirectional.fromSTEB(
                                                                                          299,
                                                                                          1,
                                                                                          0,
                                                                                          0,
                                                                                        ),
                                                                                        child: Text(
                                                                                          listViewYachtsRecord.ydesc,
                                                                                          textAlign: TextAlign.justify,
                                                                                          style:
                                                                                              FlutterFlowTheme.of(
                                                                                                context,
                                                                                              ).labelSmall.override(
                                                                                                fontFamily: 'SFPRO',
                                                                                                fontSize: 1,
                                                                                                letterSpacing: 0.0,
                                                                                                fontWeight: FontWeight.w500,
                                                                                              ),
                                                                                        ),
                                                                                      ),
                                                                                    ].divide(
                                                                                      SizedBox(
                                                                                        height: 4,
                                                                                      ),
                                                                                    ),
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
                                                ),
                                              if (_model.selectedRouteFilter !=
                                                  'All')
                                                Padding(
                                                  padding:
                                                      EdgeInsetsDirectional.fromSTEB(
                                                        0,
                                                        0,
                                                        0,
                                                        10,
                                                      ),
                                                  child: StreamBuilder<List<YachtsRecord>>(
                                                    stream: queryYachtsRecord(
                                                      queryBuilder:
                                                          (
                                                            yachtsRecord,
                                                          ) => yachtsRecord
                                                              .where(
                                                                'yloc',
                                                                isEqualTo: _model
                                                                    .ssbombay,
                                                              )
                                                              .where(
                                                                'routeNames',
                                                                arrayContains:
                                                                    _model
                                                                        .selectedRouteFilter,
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
                                                              color:
                                                                  FlutterFlowTheme.of(
                                                                    context,
                                                                  ).primary,
                                                              size: 50,
                                                            ),
                                                          ),
                                                        );
                                                      }
                                                      List<YachtsRecord>
                                                      listViewYachtsRecordList =
                                                          snapshot.data!;

                                                      return ListView.separated(
                                                        padding:
                                                            EdgeInsets.zero,
                                                        shrinkWrap: true,
                                                        scrollDirection:
                                                            Axis.vertical,
                                                        itemCount:
                                                            listViewYachtsRecordList
                                                                .length,
                                                        separatorBuilder:
                                                            (_, __) => SizedBox(
                                                              height: 10,
                                                            ),
                                                        itemBuilder: (context, listViewIndex) {
                                                          final listViewYachtsRecord =
                                                              listViewYachtsRecordList[listViewIndex];
                                                          return Padding(
                                                            padding:
                                                                EdgeInsetsDirectional.fromSTEB(
                                                                  12,
                                                                  12,
                                                                  12,
                                                                  12,
                                                                ),
                                                            child: Row(
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .max,
                                                              children: [
                                                                ClipRRect(
                                                                  borderRadius:
                                                                      BorderRadius.only(
                                                                        topLeft:
                                                                            Radius.circular(
                                                                              12,
                                                                            ),
                                                                      ),
                                                                  child: Container(
                                                                    width: 110,
                                                                    height: 110,
                                                                    decoration: BoxDecoration(
                                                                      borderRadius: BorderRadius.only(
                                                                        topLeft:
                                                                            Radius.circular(
                                                                              12,
                                                                            ),
                                                                      ),
                                                                    ),
                                                                    child: Stack(
                                                                      children: [
                                                                        Builder(
                                                                          builder:
                                                                              (
                                                                                context,
                                                                              ) {
                                                                                final kin = listViewYachtsRecord.ok
                                                                                    .toList()
                                                                                    .take(
                                                                                      1,
                                                                                    )
                                                                                    .toList();

                                                                                return ListView.builder(
                                                                                  padding: EdgeInsets.zero,
                                                                                  shrinkWrap: true,
                                                                                  scrollDirection: Axis.vertical,
                                                                                  itemCount: kin.length,
                                                                                  itemBuilder:
                                                                                      (
                                                                                        context,
                                                                                        kinIndex,
                                                                                      ) {
                                                                                        final kinItem = kin[kinIndex];
                                                                                        return ClipRRect(
                                                                                          borderRadius: BorderRadius.circular(
                                                                                            16,
                                                                                          ),
                                                                                          child: Image.network(
                                                                                            kinItem,
                                                                                            width: 100,
                                                                                            height: 100,
                                                                                            fit: BoxFit.cover,
                                                                                            alignment: Alignment(
                                                                                              0,
                                                                                              0,
                                                                                            ),
                                                                                          ),
                                                                                        );
                                                                                      },
                                                                                );
                                                                              },
                                                                        ),
                                                                      ],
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
                                                                        maxWidth:
                                                                            double.infinity,
                                                                      ),
                                                                      decoration:
                                                                          BoxDecoration(),
                                                                      child: Padding(
                                                                        padding:
                                                                            EdgeInsetsDirectional.fromSTEB(
                                                                              12,
                                                                              0,
                                                                              0,
                                                                              0,
                                                                            ),
                                                                        child: Column(
                                                                          mainAxisSize:
                                                                              MainAxisSize.min,
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.start,
                                                                          children:
                                                                              [
                                                                                Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(
                                                                                    0,
                                                                                    0,
                                                                                    0,
                                                                                    6,
                                                                                  ),
                                                                                  child: Text(
                                                                                    valueOrDefault<
                                                                                      String
                                                                                    >(
                                                                                      functions.capitalizeWords(
                                                                                        listViewYachtsRecord.yname,
                                                                                      ),
                                                                                      'Yacht',
                                                                                    ),
                                                                                    textAlign: TextAlign.start,
                                                                                    maxLines: 1,
                                                                                    style:
                                                                                        FlutterFlowTheme.of(
                                                                                          context,
                                                                                        ).headlineSmall.override(
                                                                                          fontFamily: 'SFPRO',
                                                                                          color: Color(
                                                                                            0xFF1A1A1A,
                                                                                          ),
                                                                                          fontSize: 16,
                                                                                          letterSpacing: 0,
                                                                                          fontWeight: FontWeight.w600,
                                                                                          shadows: [
                                                                                            Shadow(
                                                                                              color: Color(
                                                                                                0x26000000,
                                                                                              ),
                                                                                              offset: Offset(
                                                                                                0.0,
                                                                                                1.0,
                                                                                              ),
                                                                                              blurRadius: 2.0,
                                                                                            ),
                                                                                          ],
                                                                                        ),
                                                                                    overflow: TextOverflow.clip,
                                                                                  ),
                                                                                ),
                                                                                Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(
                                                                                    0,
                                                                                    0,
                                                                                    0,
                                                                                    4,
                                                                                  ),
                                                                                  child: Text(
                                                                                    '₹${valueOrDefault<String>(listViewYachtsRecord.routess.firstOrNull?.price?.toString(), 'price')}/ day',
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
                                                                                          fontWeight: FontWeight.w500,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                                Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(
                                                                                    0,
                                                                                    0,
                                                                                    0,
                                                                                    4,
                                                                                  ),
                                                                                  child: Text(
                                                                                    'Route - ${valueOrDefault<String>(listViewYachtsRecord.routess.firstOrNull?.route, 'route')}',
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
                                                                                          fontWeight: FontWeight.w500,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                                Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(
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
                                                                                          fontWeight: FontWeight.normal,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                                Align(
                                                                                  alignment: AlignmentDirectional(
                                                                                    0,
                                                                                    0,
                                                                                  ),
                                                                                  child: FFButtonWidget(
                                                                                    onPressed: () async {
                                                                                      context.pushNamed(
                                                                                        YachtbookingWidget.routeName,
                                                                                        queryParameters: {
                                                                                          'image': serializeParam(
                                                                                            listViewYachtsRecord.yimg,
                                                                                            ParamType.String,
                                                                                          ),
                                                                                          'description': serializeParam(
                                                                                            listViewYachtsRecord.ydesc,
                                                                                            ParamType.String,
                                                                                          ),
                                                                                          'price': serializeParam(
                                                                                            listViewYachtsRecord.yprice,
                                                                                            ParamType.int,
                                                                                          ),
                                                                                          'yref': serializeParam(
                                                                                            listViewYachtsRecord.reference,
                                                                                            ParamType.DocumentReference,
                                                                                          ),
                                                                                        }.withoutNulls,
                                                                                      );
                                                                                    },
                                                                                    text: 'Book Now',
                                                                                    options: FFButtonOptions(
                                                                                      padding: EdgeInsetsDirectional.fromSTEB(
                                                                                        16,
                                                                                        0,
                                                                                        16,
                                                                                        0,
                                                                                      ),
                                                                                      iconPadding: EdgeInsetsDirectional.fromSTEB(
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
                                                                                      borderRadius: BorderRadius.circular(
                                                                                        8,
                                                                                      ),
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                                Padding(
                                                                                  padding: EdgeInsetsDirectional.fromSTEB(
                                                                                    299,
                                                                                    1,
                                                                                    0,
                                                                                    0,
                                                                                  ),
                                                                                  child: Text(
                                                                                    listViewYachtsRecord.ydesc,
                                                                                    textAlign: TextAlign.justify,
                                                                                    style:
                                                                                        FlutterFlowTheme.of(
                                                                                          context,
                                                                                        ).labelSmall.override(
                                                                                          fontFamily: 'SFPRO',
                                                                                          fontSize: 1,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w500,
                                                                                        ),
                                                                                  ),
                                                                                ),
                                                                              ].divide(
                                                                                SizedBox(
                                                                                  height: 4,
                                                                                ),
                                                                              ),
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
                                        ),
                                        KeepAliveWidgetWrapper(
                                          builder: (context) => Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0,
                                                  0,
                                                  0,
                                                  10,
                                                ),
                                            child: StreamBuilder<List<YachtsRecord>>(
                                              stream: queryYachtsRecord(
                                                queryBuilder: (yachtsRecord) =>
                                                    yachtsRecord
                                                        .where(
                                                          'yloc',
                                                          isEqualTo:
                                                              _model.ssgoa,
                                                        )
                                                        .where(
                                                          'isAvailable',
                                                          isEqualTo: true,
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
                                                        color:
                                                            FlutterFlowTheme.of(
                                                              context,
                                                            ).primary,
                                                        size: 50,
                                                      ),
                                                    ),
                                                  );
                                                }
                                                List<YachtsRecord>
                                                listViewYachtsRecordList =
                                                    snapshot.data!;

                                                return ListView.separated(
                                                  padding: EdgeInsets.zero,
                                                  shrinkWrap: true,
                                                  scrollDirection:
                                                      Axis.vertical,
                                                  itemCount:
                                                      listViewYachtsRecordList
                                                          .length,
                                                  separatorBuilder: (_, __) =>
                                                      SizedBox(height: 10),
                                                  itemBuilder: (context, listViewIndex) {
                                                    final listViewYachtsRecord =
                                                        listViewYachtsRecordList[listViewIndex];
                                                    return Padding(
                                                      padding:
                                                          EdgeInsetsDirectional.fromSTEB(
                                                            12,
                                                            12,
                                                            12,
                                                            12,
                                                          ),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          ClipRRect(
                                                            borderRadius:
                                                                BorderRadius.only(
                                                                  topLeft:
                                                                      Radius.circular(
                                                                        12,
                                                                      ),
                                                                ),
                                                            child: Container(
                                                              width: 110,
                                                              height: 110,
                                                              decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius.only(
                                                                      topLeft:
                                                                          Radius.circular(
                                                                            12,
                                                                          ),
                                                                    ),
                                                              ),
                                                              child: Stack(
                                                                children: [
                                                                  Builder(
                                                                    builder: (context) {
                                                                      final kin = listViewYachtsRecord
                                                                          .ok
                                                                          .toList()
                                                                          .take(
                                                                            1,
                                                                          )
                                                                          .toList();

                                                                      return ListView.builder(
                                                                        padding:
                                                                            EdgeInsets.zero,
                                                                        shrinkWrap:
                                                                            true,
                                                                        scrollDirection:
                                                                            Axis.vertical,
                                                                        itemCount:
                                                                            kin.length,
                                                                        itemBuilder:
                                                                            (
                                                                              context,
                                                                              kinIndex,
                                                                            ) {
                                                                              final kinItem = kin[kinIndex];
                                                                              return ClipRRect(
                                                                                borderRadius: BorderRadius.circular(
                                                                                  16,
                                                                                ),
                                                                                child: Image.network(
                                                                                  kinItem,
                                                                                  width: 100,
                                                                                  height: 100,
                                                                                  fit: BoxFit.cover,
                                                                                  alignment: Alignment(
                                                                                    0,
                                                                                    0,
                                                                                  ),
                                                                                ),
                                                                              );
                                                                            },
                                                                      );
                                                                    },
                                                                  ),
                                                                ],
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
                                                                constraints:
                                                                    BoxConstraints(
                                                                      maxWidth:
                                                                          double
                                                                              .infinity,
                                                                    ),
                                                                decoration:
                                                                    BoxDecoration(),
                                                                child: Padding(
                                                                  padding:
                                                                      EdgeInsetsDirectional.fromSTEB(
                                                                        12,
                                                                        0,
                                                                        0,
                                                                        0,
                                                                      ),
                                                                  child: Column(
                                                                    mainAxisSize:
                                                                        MainAxisSize
                                                                            .min,
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .start,
                                                                    children:
                                                                        [
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                              0,
                                                                              0,
                                                                              0,
                                                                              6,
                                                                            ),
                                                                            child: Text(
                                                                              valueOrDefault<
                                                                                String
                                                                              >(
                                                                                functions.capitalizeWords(
                                                                                  listViewYachtsRecord.yname,
                                                                                ),
                                                                                'Yacht',
                                                                              ),
                                                                              textAlign: TextAlign.start,
                                                                              maxLines: 1,
                                                                              style:
                                                                                  FlutterFlowTheme.of(
                                                                                    context,
                                                                                  ).headlineSmall.override(
                                                                                    fontFamily: 'SFPRO',
                                                                                    color: Color(
                                                                                      0xFF1A1A1A,
                                                                                    ),
                                                                                    fontSize: 16,
                                                                                    letterSpacing: 0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    shadows: [
                                                                                      Shadow(
                                                                                        color: Color(
                                                                                          0x26000000,
                                                                                        ),
                                                                                        offset: Offset(
                                                                                          0.0,
                                                                                          1.0,
                                                                                        ),
                                                                                        blurRadius: 2.0,
                                                                                      ),
                                                                                    ],
                                                                                  ),
                                                                              overflow: TextOverflow.clip,
                                                                            ),
                                                                          ),
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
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
                                                                                    fontWeight: FontWeight.w500,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                              0,
                                                                              0,
                                                                              0,
                                                                              4,
                                                                            ),
                                                                            child: Text(
                                                                              'Route - ${valueOrDefault<String>(listViewYachtsRecord.routess.firstOrNull?.route, 'route')}',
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
                                                                                    fontWeight: FontWeight.w500,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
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
                                                                                    fontWeight: FontWeight.normal,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                          Align(
                                                                            alignment: AlignmentDirectional(
                                                                              0,
                                                                              0,
                                                                            ),
                                                                            child: FFButtonWidget(
                                                                              onPressed: () async {
                                                                                context.pushNamed(
                                                                                  YachtbookingWidget.routeName,
                                                                                  queryParameters: {
                                                                                    'image': serializeParam(
                                                                                      listViewYachtsRecord.yimg,
                                                                                      ParamType.String,
                                                                                    ),
                                                                                    'description': serializeParam(
                                                                                      listViewYachtsRecord.ydesc,
                                                                                      ParamType.String,
                                                                                    ),
                                                                                    'price': serializeParam(
                                                                                      listViewYachtsRecord.yprice,
                                                                                      ParamType.int,
                                                                                    ),
                                                                                    'yref': serializeParam(
                                                                                      listViewYachtsRecord.reference,
                                                                                      ParamType.DocumentReference,
                                                                                    ),
                                                                                  }.withoutNulls,
                                                                                );
                                                                              },
                                                                              text: 'Book Now',
                                                                              options: FFButtonOptions(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(
                                                                                  16,
                                                                                  0,
                                                                                  16,
                                                                                  0,
                                                                                ),
                                                                                iconPadding: EdgeInsetsDirectional.fromSTEB(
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
                                                                                borderRadius: BorderRadius.circular(
                                                                                  8,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                          Padding(
                                                                            padding: EdgeInsetsDirectional.fromSTEB(
                                                                              299,
                                                                              1,
                                                                              0,
                                                                              0,
                                                                            ),
                                                                            child: Text(
                                                                              listViewYachtsRecord.ydesc,
                                                                              textAlign: TextAlign.justify,
                                                                              style:
                                                                                  FlutterFlowTheme.of(
                                                                                    context,
                                                                                  ).labelSmall.override(
                                                                                    fontFamily: 'SFPRO',
                                                                                    fontSize: 1,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w500,
                                                                                  ),
                                                                            ),
                                                                          ),
                                                                        ].divide(
                                                                          SizedBox(
                                                                            height:
                                                                                4,
                                                                          ),
                                                                        ),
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
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(0, 1),
                        child: Container(
                          width: double.infinity,
                          height: 70,
                          child: Stack(
                            children: [
                              wrapWithModel(
                                model: _model.navbarsModel,
                                updateCallback: () => safeSetState(() {}),
                                child: const SizedBox.shrink(),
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
    );
  }
}
