import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'bookingmodal_model.dart';
export 'bookingmodal_model.dart';

/// Design a visually rich yet premium “View Booking Details” component for a
/// luxury yacht booking app named “Nanda Luxury Yachts”.
///
/// Overall Style:
///
/// White background
///
/// High-end luxury travel aesthetic
///
/// Clean, modern, visually engaging
///
/// Uses icons and imagery, but still elegant
///
/// 🖼 TOP VISUAL SECTION (IMPORTANT)
///
/// At the top, add a wide yacht image thumbnail (16:9 ratio)
///
/// Image should feel premium, ocean/luxury vibe
///
/// Apply soft gradient overlay at bottom of image
///
/// Yacht name overlaid on image (bold, white text)
///
/// 📌 CONTENT SECTION (Below Image)
///
/// Content should be arranged in icon + text rows for visual interest.
///
/// Each row includes:
///
/// Small minimal icon (outlined style)
///
/// Title + value aligned cleanly
///
/// Rows to include:
///
/// 🧍 Guest Name (user icon)
///
/// 👥 Number of Guests
///
/// 📅 Date of Booking
///
/// ⏱ Duration / Time Slot
///
/// 📍 Pickup Location / Marina
///
/// 💰 Total Amount (slightly highlighted)
///
/// 🎨 VISUAL DETAILS
///
/// Use icons consistently (thin stroke, monochrome)
///
/// Section separators using soft dividers or spacing
///
/// Pricing row slightly larger or accent colored
///
/// No heavy cards, but subtle background tint per section is allowed
///
/// 🔘 ACTION AREA (BOTTOM – STRONG VISUAL)
///
/// Sticky bottom section with:
///
/// Accept Booking button (solid dark navy / luxury accent)
///
/// Reject Booking button (outline or soft grey)
///
/// Buttons should feel bold, confident, tap-friendly
///
/// UX & TECH CONSTRAINTS
///
/// Component will open inside a bottom sheet
///
/// Content must be scrollable
///
/// No fixed heights
///
/// Buttons must always remain accessible
///
/// Mood Keywords:
/// Premium travel, yacht charter, elite experience, modern luxury, visually
/// engaging
///
/// Avoid:
///
/// Cartoon icons
///
/// Loud colors
///
/// Over-rounded cards
///
/// Empty boring layouts
///
/// The component should instantly feel worth lakhs, not like a normal booking
/// app.Design it to look like a premium yacht booking confirmation screen
/// used by luxury travel companies in Dubai or Monaco.
class BookingmodalWidget extends StatefulWidget {
  const BookingmodalWidget({super.key, required this.bookingDoc});

  final DocumentReference? bookingDoc;

  @override
  State<BookingmodalWidget> createState() => _BookingmodalWidgetState();
}

class _BookingmodalWidgetState extends State<BookingmodalWidget> {
  late BookingmodalModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BookingmodalModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<BookRecord>>(
      stream: queryBookRecord(singleRecord: true),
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
        List<BookRecord> containerBookRecordList = snapshot.data!;
        // Return an empty Container when the item does not exist.
        if (snapshot.data!.isEmpty) {
          return Container();
        }
        final containerBookRecord = containerBookRecordList.isNotEmpty
            ? containerBookRecordList.first
            : null;

        return Container(
          decoration: BoxDecoration(color: Colors.transparent),
          child: Container(
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(32, 24, 32, 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                16,
                                0,
                                16,
                                0,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Icon(
                                    Icons.person_outline,
                                    color: FlutterFlowTheme.of(
                                      context,
                                    ).secondaryText,
                                    size: 20,
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Guest Name',
                                          style: FlutterFlowTheme.of(context)
                                              .labelMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: FlutterFlowTheme.of(
                                                  context,
                                                ).secondaryText,
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                        Text(
                                          valueOrDefault<String>(
                                            containerBookRecord?.fullname,
                                            'Name of Guest',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyLarge
                                              .override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ].divide(SizedBox(width: 16)),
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
                                height: 1,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF0F0F0),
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
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Icon(
                                    Icons.group_outlined,
                                    color: FlutterFlowTheme.of(
                                      context,
                                    ).secondaryText,
                                    size: 20,
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Number of Guests',
                                          style: FlutterFlowTheme.of(context)
                                              .labelMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: FlutterFlowTheme.of(
                                                  context,
                                                ).secondaryText,
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                        Text(
                                          valueOrDefault<String>(
                                            containerBookRecord?.nog
                                                ?.toString(),
                                            'Number of guests',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyLarge
                                              .override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ].divide(SizedBox(width: 16)),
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
                                height: 1,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF0F0F0),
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
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Icon(
                                    Icons.calendar_today_outlined,
                                    color: FlutterFlowTheme.of(
                                      context,
                                    ).secondaryText,
                                    size: 20,
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Date of Booking',
                                          style: FlutterFlowTheme.of(context)
                                              .labelMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: FlutterFlowTheme.of(
                                                  context,
                                                ).secondaryText,
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                        Text(
                                          valueOrDefault<String>(
                                            containerBookRecord?.cin
                                                ?.toString(),
                                            'Date of Booking',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyLarge
                                              .override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ].divide(SizedBox(width: 16)),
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
                                height: 1,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF0F0F0),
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
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Icon(
                                    Icons.schedule_outlined,
                                    color: FlutterFlowTheme.of(
                                      context,
                                    ).secondaryText,
                                    size: 20,
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          ' Route and Booking Price',
                                          style: FlutterFlowTheme.of(context)
                                              .labelMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: FlutterFlowTheme.of(
                                                  context,
                                                ).secondaryText,
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                        Text(
                                          valueOrDefault<String>(
                                            '${valueOrDefault<String>(containerBookRecord?.selRout, 'Route')}-${valueOrDefault<String>(containerBookRecord?.vendorearning?.toString(), 'route and earning')}',
                                            'Route and Price',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyLarge
                                              .override(
                                                fontFamily: 'SFPRO',
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ].divide(SizedBox(width: 16)),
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
                                height: 1,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF0F0F0),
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
                                height: 1,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF0F0F0),
                                ),
                              ),
                            ),
                          ].divide(SizedBox(height: 16)),
                        ),
                      ].divide(SizedBox(height: 20)),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(32, 24, 32, 24),
                    child: Container(
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 8,
                            color: Color(0x1A000000),
                            offset: Offset(0, -2),
                            spreadRadius: 0,
                          ),
                        ],
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(16),
                          bottomRight: Radius.circular(16),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FFButtonWidget(
                              onPressed: () async {
                                await containerBookRecord!.reference.update(
                                  createBookRecordData(status: 'accepted'),
                                );
                                FFAppState().isRinging = false;
                                FFAppState().activeBookingRef = null;
                                Navigator.pop(context);
                              },
                              text: 'Accept Booking',
                              options: FFButtonOptions(
                                width: double.infinity,
                                height: 56,
                                padding: EdgeInsets.all(8),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0,
                                  0,
                                  0,
                                  0,
                                ),
                                color: Color(0xFF1A237E),
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .override(
                                      fontFamily: 'SFPRO',
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                                elevation: 0,
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            FFButtonWidget(
                              onPressed: () async {
                                await containerBookRecord!.reference.update(
                                  createBookRecordData(status: 'rejected'),
                                );
                                FFAppState().isRinging = false;
                                FFAppState().activeBookingRef = null;
                                safeSetState(() {});
                                Navigator.pop(context);
                              },
                              text: 'Reject Booking',
                              options: FFButtonOptions(
                                width: double.infinity,
                                height: 56,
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
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .override(
                                      fontFamily: 'SFPRO',
                                      color: FlutterFlowTheme.of(
                                        context,
                                      ).secondaryText,
                                      letterSpacing: 0.0,
                                    ),
                                elevation: 0,
                                borderSide: BorderSide(
                                  color: Color(0xFFE0E3E7),
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ].divide(SizedBox(height: 12)),
                        ),
                      ),
                    ),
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
