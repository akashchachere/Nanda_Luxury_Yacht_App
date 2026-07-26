import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'instruct_model.dart';
export 'instruct_model.dart';

/// Design a clean, elegant instruction page for Nanda Luxury Yachts to guide
/// customers before and during their yacht journey.
///
/// The page should feel premium, calm, and easy to understand.
/// Include:
/// Header: “Yacht Travel Instructions” with a short subtitle about smooth and
/// safe luxury sailing.
/// Before Boarding: Arrive 15–20 minutes early, carry valid ID, verify
/// booking details, follow crew guidance.
/// During the Trip: Safety briefing by crew, life jackets available, respect
/// other guests, follow yacht rules.
/// Safety & Rules: No illegal substances, no leaning over railings, smoking
/// only where permitted, children under supervision.
/// What to Carry: Sunglasses, sunscreen, comfortable footwear, personal
/// medication if needed.
/// Weather Policy: Trips depend on weather conditions; rescheduling or
/// refunds apply as per policy.
/// Support Section: Contact support for assistance
/// Design with card-based sections, soft shadows, rounded corners,
/// ocean-inspired colors, and mobile-first layout.
class InstructWidget extends StatefulWidget {
  const InstructWidget({super.key});

  static String routeName = 'instruct';
  static String routePath = '/instruct';

  @override
  State<InstructWidget> createState() => _InstructWidgetState();
}

class _InstructWidgetState extends State<InstructWidget> {
  late InstructModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InstructModel());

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
        appBar: AppBar(
          backgroundColor: Color(0xFF1A365D),
          automaticallyImplyLeading: false,
          leading: Container(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(8, 0, 8, 0),
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  context.safePop();
                },
                child: Icon(
                  Icons.arrow_back_ios,
                  color: FlutterFlowTheme.of(context).info,
                  size: 24,
                ),
              ),
            ),
          ),
          title: Container(
            child: Text(
              'Nanda Luxury Yachts',
              style: FlutterFlowTheme.of(context).titleMedium.override(
                fontFamily: 'SFPRO',
                color: FlutterFlowTheme.of(context).info,
                fontSize: 18,
                letterSpacing: 0.0,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0,
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Opacity(
              opacity: 0.95,
              child: Container(
                width: double.infinity,
                height: 280,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    alignment: AlignmentDirectional(0, 0),
                    image: Image.network(
                      'https://images.unsplash.com/photo-1714834654357-f4cab4a8e871?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHJhbmRvbXx8fHx8fHx8fDE3NjczNDA5MDh8&ixlib=rb-4.1.0&q=80&w=1080',
                    ).image,
                  ),
                ),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(color: Color(0x40000000)),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(24, 0, 24, 0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Yacht Travel Instructions',
                          textAlign: TextAlign.center,
                          style: FlutterFlowTheme.of(context).displayMedium
                              .override(
                                fontFamily: 'SFPRO',
                                color: FlutterFlowTheme.of(context).info,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(0, 12, 0, 0),
                          child: Text(
                            'Your guide to a smooth and safe luxury sailing experience',
                            textAlign: TextAlign.center,
                            style: FlutterFlowTheme.of(context).bodyLarge
                                .override(
                                  fontFamily: 'SFPRO',
                                  color: Color(0xFFE2E8F0),
                                  letterSpacing: 0.0,
                                  lineHeight: 1.5,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24, 0, 24, 0),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(24),
                        child: Container(
                          width: 599,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 20,
                                color: Color(0x1A000000),
                                offset: Offset(0.0, 4),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE3F2FD),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0, 0),
                                    child: Icon(
                                      Icons.schedule_rounded,
                                      color: Color(0xFF1976D2),
                                      size: 28,
                                    ),
                                  ),
                                ),
                                Expanded(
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
                                          12,
                                        ),
                                        child: Text(
                                          'Before Boarding',
                                          style: FlutterFlowTheme.of(context)
                                              .titleLarge
                                              .override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Arrive 15–20 minutes early for check-in',
                                          textAlign: TextAlign.start,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Carry a valid government ID',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Confirm booking details with the crew',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Text(
                                        '• Follow boarding instructions carefully',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF64748B),
                                              letterSpacing: 0.0,
                                              lineHeight: 1.6,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ].divide(SizedBox(width: 16)),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(24),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 20,
                                color: Color(0x1A000000),
                                offset: Offset(0.0, 4),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE8F5E8),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0, 0),
                                    child: Icon(
                                      Icons.sailing_rounded,
                                      color: Color(0xFF2E7D32),
                                      size: 28,
                                    ),
                                  ),
                                ),
                                Expanded(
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
                                          12,
                                        ),
                                        child: Text(
                                          'During the Journey',
                                          style: FlutterFlowTheme.of(context)
                                              .titleLarge
                                              .override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Attend the mandatory safety briefing',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Life jackets are available for all guests',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Maintain decorum and respect onboard',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Text(
                                        '• Follow crew guidance at all times',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF64748B),
                                              letterSpacing: 0.0,
                                              lineHeight: 1.6,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ].divide(SizedBox(width: 16)),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(24),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 20,
                                color: Color(0x1A000000),
                                offset: Offset(0.0, 4),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFFEF2E5),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0, 0),
                                    child: Icon(
                                      Icons.security_rounded,
                                      color: Color(0xFFED6C02),
                                      size: 28,
                                    ),
                                  ),
                                ),
                                Expanded(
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
                                          12,
                                        ),
                                        child: Text(
                                          'Safety & Rules',
                                          style: FlutterFlowTheme.of(context)
                                              .titleLarge
                                              .override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• No illegal substances or misuse of alcohol',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Avoid leaning over railings or restricted zones',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Smoking only in permitted areas',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Text(
                                        '• Children must remain under adult supervision',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF64748B),
                                              letterSpacing: 0.0,
                                              lineHeight: 1.6,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ].divide(SizedBox(width: 16)),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(24),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 20,
                                color: Color(0x1A000000),
                                offset: Offset(0.0, 4),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFF3E5F5),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0, 0),
                                    child: Icon(
                                      Icons.luggage_rounded,
                                      color: Color(0xFF7B1FA2),
                                      size: 28,
                                    ),
                                  ),
                                ),
                                Expanded(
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
                                          12,
                                        ),
                                        child: Text(
                                          'What to Bring',
                                          style: FlutterFlowTheme.of(context)
                                              .titleLarge
                                              .override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Sunglasses, sunscreen, light clothing',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Comfortable, non-slip footwear',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Text(
                                        '• Personal medication if required',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF64748B),
                                              letterSpacing: 0.0,
                                              lineHeight: 1.6,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ].divide(SizedBox(width: 16)),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(24),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            boxShadow: [
                              BoxShadow(
                                blurRadius: 20,
                                color: Color(0x1A000000),
                                offset: Offset(0.0, 4),
                              ),
                            ],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(12),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: Color(0xFFE1F5FE),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Align(
                                    alignment: AlignmentDirectional(0, 0),
                                    child: Icon(
                                      Icons.cloud_rounded,
                                      color: Color(0xFF0288D1),
                                      size: 28,
                                    ),
                                  ),
                                ),
                                Expanded(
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
                                          12,
                                        ),
                                        child: Text(
                                          'Weather Advisory',
                                          style: FlutterFlowTheme.of(context)
                                              .titleLarge
                                              .override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                          0,
                                          0,
                                          0,
                                          8,
                                        ),
                                        child: Text(
                                          '• Trips depend on weather and sea conditions',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFF64748B),
                                                letterSpacing: 0.0,
                                                lineHeight: 1.6,
                                              ),
                                        ),
                                      ),
                                      Text(
                                        '• In case of unsafe conditions, rescheduling or refunds apply as per policy',
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily: 'SFPRO',
                                              color: Color(0xFF64748B),
                                              letterSpacing: 0.0,
                                              lineHeight: 1.6,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ].divide(SizedBox(width: 16)),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        'Your safety, comfort, and experience are our highest priorities at Nanda Luxury Yachts.',
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'SFPRO',
                          color: Color(0xFF94A3B8),
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                      ),
                    ].divide(SizedBox(height: 20)).addToStart(SizedBox(height: 32)).addToEnd(SizedBox(height: 32)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
