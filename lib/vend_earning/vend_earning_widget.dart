import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'vend_earning_model.dart';
export 'vend_earning_model.dart';

/// Create a detailed and elegant **Vendor Earnings Page** for the "Nanda
/// Luxury Yachts" application.
///
/// This page is meant for yacht vendors to track and review the earnings from
/// their previous yacht bookings.
///
/// **Key Features to Include:**
///
/// 1. **Header Section:**
///    - Title: “Earnings Summary”
///    - Subheading: “Track your past trip revenues”
///    - Filter option: Select by date range or yacht
///
/// 2. **Total Earnings Overview (Top Cards):**
///    - Total Earnings (₹)
///    - Total Trips Completed
///    - Average Earning per Trip
///    - Current Month Earnings
///
/// 3. **Earnings History List (Scrollable List View):**
///    - Each row should include:
///      - Yacht Name
///      - Customer Name
///      - Trip Date(s)
///      - Trip Duration
///      - Total Earned (₹)
///      - Booking Status (Completed, Cancelled)
///
/// 4. **Graph or Chart (Optional but recommended):**
///    - Line or bar chart showing earnings trend over time (weekly/monthly)
///    - Use `charts_flutter` or similar visual package integration
///
/// 5. **Design Style:**
///    - Premium & minimal UI
///    - Use navy, white, and gold color scheme
///    - Clean card layouts, readable fonts
class VendEarningWidget extends StatefulWidget {
  const VendEarningWidget({super.key});

  static String routeName = 'vendEarning';
  static String routePath = '/vendEarning';

  @override
  State<VendEarningWidget> createState() => _VendEarningWidgetState();
}

class _VendEarningWidgetState extends State<VendEarningWidget> {
  late VendEarningModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VendEarningModel());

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
        backgroundColor: Color(0xFF0A1A2A),
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 30,
            borderWidth: 1,
            buttonSize: 60,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: Color(0xFF141313),
              size: 30,
            ),
            onPressed: () async {
              context.pop();
            },
          ),
          title: Text(
            'Page Title',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
              fontFamily: 'SFPRO',
              color: Colors.white,
              fontSize: 22,
              letterSpacing: 0.0,
            ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 2,
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 180,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0A1A2A), Color(0xFF1C3048)],
                  stops: [0, 1],
                  begin: AlignmentDirectional(0, 1),
                  end: AlignmentDirectional(0, -1),
                ),
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24, 60, 24, 0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Earnings Summary',
                              style: FlutterFlowTheme.of(context).headlineMedium
                                  .override(
                                    fontFamily: 'SFPRO',
                                    color: Colors.white,
                                    fontSize: 24,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                0,
                                4,
                                0,
                                0,
                              ),
                              child: Text(
                                'Track your past trip revenues',
                                style: FlutterFlowTheme.of(context).bodyMedium
                                    .override(
                                      fontFamily: 'SFPRO',
                                      color: Color(0xFFB0B8C1),
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(0x33FFFFFF),
                            shape: BoxShape.circle,
                          ),
                          child: Align(
                            alignment: AlignmentDirectional(0, 0),
                            child: Icon(
                              Icons.filter_list,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 16, 0, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 120,
                            decoration: BoxDecoration(
                              color: Color(0x33FFFFFF),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(8),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'All Yachts',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SFPRO',
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                        ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      4,
                                      0,
                                      4,
                                      0,
                                    ),
                                    child: Icon(
                                      Icons.keyboard_arrow_down,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            width: 160,
                            decoration: BoxDecoration(
                              color: Color(0x33FFFFFF),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(8),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'Last 6 months',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          fontFamily: 'SFPRO',
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                        ),
                                  ),
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      4,
                                      0,
                                      4,
                                      0,
                                    ),
                                    child: Icon(
                                      Icons.keyboard_arrow_down,
                                      color: Colors.white,
                                      size: 16,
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
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(0, 24, 0, 0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Color(0xFFF5F7FA),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            24,
                            0,
                            24,
                            24,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Expanded(
                                    child: Container(
                                      width: 100,
                                      height: 120,
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 10,
                                            color: Color(0x26000000),
                                            offset: Offset(0, 4),
                                          ),
                                        ],
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFF1C3048),
                                            Color(0xFF0A1A2A),
                                          ],
                                          stops: [0, 1],
                                          begin: AlignmentDirectional(0, 1),
                                          end: AlignmentDirectional(0, -1),
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Total Earnings',
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    color: Color(0xFFB0B8C1),
                                                    letterSpacing: 0.0,
                                                  ),
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    0,
                                                    0,
                                                  ),
                                              child: Text(
                                                '₹1,245,800',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).headlineMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFFFFD700),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    0,
                                                    0,
                                                  ),
                                              child: Text(
                                                '+12.5% from last period',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Colors.green,
                                                      letterSpacing: 0.0,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Container(
                                      width: 100,
                                      height: 120,
                                      decoration: BoxDecoration(
                                        boxShadow: [
                                          BoxShadow(
                                            blurRadius: 10,
                                            color: Color(0x26000000),
                                            offset: Offset(0, 4),
                                          ),
                                        ],
                                        gradient: LinearGradient(
                                          colors: [
                                            Color(0xFF1C3048),
                                            Color(0xFF0A1A2A),
                                          ],
                                          stops: [0, 1],
                                          begin: AlignmentDirectional(0, 1),
                                          end: AlignmentDirectional(0, -1),
                                        ),
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(16),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Total Trips',
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    color: Color(0xFFB0B8C1),
                                                    letterSpacing: 0.0,
                                                  ),
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    0,
                                                    0,
                                                  ),
                                              child: Text(
                                                '32',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).headlineMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Colors.white,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    0,
                                                    0,
                                                  ),
                                              child: Text(
                                                '+8 trips from last period',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodySmall.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Colors.green,
                                                      letterSpacing: 0.0,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 16)),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  0,
                                  16,
                                  0,
                                  0,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        width: 100,
                                        height: 120,
                                        decoration: BoxDecoration(
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 10,
                                              color: Color(0x26000000),
                                              offset: Offset(0, 4),
                                            ),
                                          ],
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xFF1C3048),
                                              Color(0xFF0A1A2A),
                                            ],
                                            stops: [0, 1],
                                            begin: AlignmentDirectional(0, 1),
                                            end: AlignmentDirectional(0, -1),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(16),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Avg. per Trip',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFFB0B8C1),
                                                      letterSpacing: 0.0,
                                                    ),
                                              ),
                                              Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0,
                                                      8,
                                                      0,
                                                      0,
                                                    ),
                                                child: Text(
                                                  '₹38,931',
                                                  style:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).headlineMedium.override(
                                                        fontFamily: 'SFPRO',
                                                        color: Colors.white,
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0,
                                                      8,
                                                      0,
                                                      0,
                                                    ),
                                                child: Text(
                                                  '+5.2% from last period',
                                                  style:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).bodySmall.override(
                                                        fontFamily: 'SFPRO',
                                                        color: Colors.green,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        width: 100,
                                        height: 120,
                                        decoration: BoxDecoration(
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 10,
                                              color: Color(0x26000000),
                                              offset: Offset(0, 4),
                                            ),
                                          ],
                                          gradient: LinearGradient(
                                            colors: [
                                              Color(0xFF1C3048),
                                              Color(0xFF0A1A2A),
                                            ],
                                            stops: [0, 1],
                                            begin: AlignmentDirectional(0, 1),
                                            end: AlignmentDirectional(0, -1),
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(16),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'This Month',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFFB0B8C1),
                                                      letterSpacing: 0.0,
                                                    ),
                                              ),
                                              Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0,
                                                      8,
                                                      0,
                                                      0,
                                                    ),
                                                child: Text(
                                                  '₹245,600',
                                                  style:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).headlineMedium.override(
                                                        fontFamily: 'SFPRO',
                                                        color: Color(
                                                          0xFFFFD700,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0,
                                                      8,
                                                      0,
                                                      0,
                                                    ),
                                                child: Text(
                                                  '+18.3% from last month',
                                                  style:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).bodySmall.override(
                                                        fontFamily: 'SFPRO',
                                                        color: Colors.green,
                                                        letterSpacing: 0.0,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 16)),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  0,
                                  24,
                                  0,
                                  0,
                                ),
                                child: Container(
                                  width: double.infinity,
                                  height: 200,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 10,
                                        color: Color(0x12000000),
                                        offset: Offset(0, 4),
                                      ),
                                    ],
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                      16,
                                      0,
                                      16,
                                      16,
                                    ),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Earnings Trend',
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).titleMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            Container(
                                              width: 100,
                                              decoration: BoxDecoration(
                                                color: Color(0xFFF5F7FA),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: Padding(
                                                padding: EdgeInsets.all(8),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      'Monthly',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodySmall.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF0A1A2A,
                                                            ),
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional.fromSTEB(
                                                            4,
                                                            0,
                                                            4,
                                                            0,
                                                          ),
                                                      child: Icon(
                                                        Icons
                                                            .keyboard_arrow_down,
                                                        color: Color(
                                                          0xFF0A1A2A,
                                                        ),
                                                        size: 16,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                0,
                                                16,
                                                0,
                                                0,
                                              ),
                                          child: Container(
                                            width: double.infinity,
                                            height: 140,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                            ),
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    0,
                                                    0,
                                                    24,
                                                  ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Container(
                                                    width: 30,
                                                    height: 60,
                                                    decoration: BoxDecoration(
                                                      color: Color(0x33FFD700),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4,
                                                          ),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                            0,
                                                            1,
                                                          ),
                                                      child: Container(
                                                        width: 30,
                                                        height: 40,
                                                        decoration: BoxDecoration(
                                                          color: Color(
                                                            0xFFFFD700,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                4,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 30,
                                                    height: 80,
                                                    decoration: BoxDecoration(
                                                      color: Color(0x33FFD700),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4,
                                                          ),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                            0,
                                                            1,
                                                          ),
                                                      child: Container(
                                                        width: 30,
                                                        height: 60,
                                                        decoration: BoxDecoration(
                                                          color: Color(
                                                            0xFFFFD700,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                4,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 30,
                                                    height: 100,
                                                    decoration: BoxDecoration(
                                                      color: Color(0x33FFD700),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4,
                                                          ),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                            0,
                                                            1,
                                                          ),
                                                      child: Container(
                                                        width: 30,
                                                        height: 80,
                                                        decoration: BoxDecoration(
                                                          color: Color(
                                                            0xFFFFD700,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                4,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 30,
                                                    height: 70,
                                                    decoration: BoxDecoration(
                                                      color: Color(0x33FFD700),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4,
                                                          ),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                            0,
                                                            1,
                                                          ),
                                                      child: Container(
                                                        width: 30,
                                                        height: 50,
                                                        decoration: BoxDecoration(
                                                          color: Color(
                                                            0xFFFFD700,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                4,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 30,
                                                    height: 90,
                                                    decoration: BoxDecoration(
                                                      color: Color(0x33FFD700),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4,
                                                          ),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                            0,
                                                            1,
                                                          ),
                                                      child: Container(
                                                        width: 30,
                                                        height: 70,
                                                        decoration: BoxDecoration(
                                                          color: Color(
                                                            0xFFFFD700,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                4,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 30,
                                                    height: 110,
                                                    decoration: BoxDecoration(
                                                      color: Color(0x33FFD700),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            4,
                                                          ),
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                            0,
                                                            1,
                                                          ),
                                                      child: Container(
                                                        width: 30,
                                                        height: 90,
                                                        decoration: BoxDecoration(
                                                          color: Color(
                                                            0xFFFFD700,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                4,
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
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  0,
                                  24,
                                  0,
                                  16,
                                ),
                                child: Text(
                                  'Earnings History',
                                  style: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .override(
                                        fontFamily: 'SFPRO',
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 10,
                                      color: Color(0x12000000),
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              'Yacht',
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    color: Color(0xFF0A1A2A),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            Text(
                                              'Customer',
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    color: Color(0xFF0A1A2A),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            Text(
                                              'Date',
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    color: Color(0xFF0A1A2A),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            Text(
                                              'Duration',
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    color: Color(0xFF0A1A2A),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            Text(
                                              'Earnings',
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    color: Color(0xFF0A1A2A),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                            Text(
                                              'Status',
                                              style:
                                                  FlutterFlowTheme.of(
                                                    context,
                                                  ).bodyMedium.override(
                                                    fontFamily: 'SFPRO',
                                                    color: Color(0xFF0A1A2A),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Divider(
                                        thickness: 1,
                                        color: Color(0xFFF5F7FA),
                                      ),
                                      ListView(
                                        padding: EdgeInsets.zero,
                                        primary: false,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0,
                                                  12,
                                                  0,
                                                  12,
                                                ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      'Azure Dream',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF0A1A2A,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                    Text(
                                                      'R. Sharma',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF0A1A2A,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                    Text(
                                                      'Dec 15',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF0A1A2A,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                    Text(
                                                      '3 days',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF0A1A2A,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                    Text(
                                                      '₹85,000',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF0A1A2A,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                    ),
                                                    Container(
                                                      width: 80,
                                                      decoration: BoxDecoration(
                                                        color: Color(
                                                          0x1A4CAF50,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              12,
                                                            ),
                                                      ),
                                                      child: Padding(
                                                        padding: EdgeInsets.all(
                                                          4,
                                                        ),
                                                        child: Text(
                                                          'Completed',
                                                          textAlign:
                                                              TextAlign.center,
                                                          style:
                                                              FlutterFlowTheme.of(
                                                                context,
                                                              ).bodySmall.override(
                                                                fontFamily:
                                                                    'SFPRO',
                                                                color: Colors
                                                                    .green,
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          Divider(
                                            thickness: 1,
                                            color: Color(0xFFF5F7FA),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0,
                                                  12,
                                                  0,
                                                  12,
                                                ),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      'Royal Odyssey',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF0A1A2A,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                    Text(
                                                      'A. Patel',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF0A1A2A,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                    Text(
                                                      'Dec 10',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF0A1A2A,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                    Text(
                                                      '5 days',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            color: Color(
                                                              0xFF0A1A2A,
                                                            ),
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                    Text(
                                                      '₹120,600',
                                                      style:
                                                          FlutterFlowTheme.of(
                                                            context,
                                                          ).bodyMedium.override(
                                                            fontFamily: 'SFPRO',
                                                            fontSize: 14,
                                                            letterSpacing: 0.0,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                              ],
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
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
