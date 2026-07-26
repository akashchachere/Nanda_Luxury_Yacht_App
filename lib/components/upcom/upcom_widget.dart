import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/razorpay/razorpay_payment_sheet.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'upcom_model.dart';
export 'upcom_model.dart';

/// Design a beautiful, modern Confirmed Trip component for the user side of
/// Nanda Luxury Yachts.
///
/// The component should clearly show that the booking is confirmed and feel
/// premium, calm, and reassuring.
///
/// Include:
///
/// A success header with a checkmark icon and text: Trip Confirmed
///
/// Yacht name and booking ID prominently displayed
///
/// Trip details in a clean card layout:
///
/// Date & time of journey
///
/// Duration / hours booked
///
/// Number of guests
///
/// Boarding location
///
/// Payment summary:
///
/// Total amount paid (GST included)
///
/// Payment status: Paid
///
/// Subtle divider between sections for clarity
///
/// Optional CTA buttons:
///
/// View Trip Details
///
/// Contact Support
///
/// Design guidelines:
///
/// Use rounded cards, soft shadows, and modern typography
///
/// Ocean-inspired colors (navy, white, soft teal accents)
///
/// Minimal icons for each detail row
///
/// Smooth fade or slide-in animation
///
/// Mobile-first, readable, and clutter-free layout
///
/// Footer note: We look forward to welcoming you aboard. Have a wonderful
/// journey with Nanda Luxury Yachts.
class UpcomWidget extends StatefulWidget {
  const UpcomWidget({super.key});

  @override
  State<UpcomWidget> createState() => _UpcomWidgetState();
}

class _UpcomWidgetState extends State<UpcomWidget> {
  late UpcomModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UpcomModel());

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
      decoration: BoxDecoration(color: Colors.transparent),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(20, 20, 20, 20),
        child: StreamBuilder<List<BookRecord>>(
          stream: queryBookRecord(
            queryBuilder: (bookRecord) => bookRecord
                .where('usid', isEqualTo: currentUserUid)
                .where('status', isEqualTo: 'accepted'),
            singleRecord: true,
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
            List<BookRecord> containerBookRecordList = snapshot.data!;
            // Return an empty Container when the item does not exist.
            if (snapshot.data!.isEmpty) {
              return Container();
            }
            final containerBookRecord = containerBookRecordList.isNotEmpty
                ? containerBookRecordList.first
                : null;

            return Container(
              width: 600,
              height: 450,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
                boxShadow: [
                  BoxShadow(
                    blurRadius: 12,
                    color: Color(0x1A4B39EF),
                    offset: Offset(0, 4),
                    spreadRadius: 0,
                  ),
                ],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booked Yacht Details',
                            style: FlutterFlowTheme.of(context).titleLarge
                                .override(
                                  fontFamily: 'SFPRO',
                                  color: FlutterFlowTheme.of(
                                    context,
                                  ).primaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          Icon(
                            Icons.directions_boat_outlined,
                            color: FlutterFlowTheme.of(context).primaryText,
                            size: 24,
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Icon(
                            Icons.event,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 20,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Yacht Name - ${containerBookRecord?.bookedyacht}',
                                  style: FlutterFlowTheme.of(context).bodyLarge
                                      .override(
                                        fontFamily: 'SFPRO',
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                                Text(
                                  'Yacht Company - ${containerBookRecord?.bcomp}',
                                  style: FlutterFlowTheme.of(context).bodyMedium
                                      .override(
                                        fontFamily: 'SFPRO',
                                        color: Color(0xFF060606),
                                        letterSpacing: 0.0,
                                      ),
                                ),
                                Text(
                                  'Checkin Date - ${containerBookRecord?.cin?.toString()}',
                                  style: FlutterFlowTheme.of(context).bodyMedium
                                      .override(
                                        fontFamily: 'SFPRO',
                                        color: FlutterFlowTheme.of(
                                          context,
                                        ).primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ].divide(SizedBox(width: 12)),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Icon(
                            Icons.schedule,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 20,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Guests -${containerBookRecord?.nog?.toString()}• Route - ${containerBookRecord?.selRout}',
                                  style: FlutterFlowTheme.of(context).bodyMedium
                                      .override(
                                        fontFamily: 'SFPRO',
                                        color: FlutterFlowTheme.of(
                                          context,
                                        ).primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ].divide(SizedBox(width: 12)),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Icon(
                            Icons.currency_rupee,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 20,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Price To Be Paid - ₹${containerBookRecord?.bprice?.toString()}',
                                  style: FlutterFlowTheme.of(context).bodyMedium
                                      .override(
                                        fontFamily: 'SFPRO',
                                        color: FlutterFlowTheme.of(
                                          context,
                                        ).primaryText,
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ].divide(SizedBox(width: 12)),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Icon(
                            Icons.person_outlined,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 20,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Captain name - ${containerBookRecord?.bcname}',
                                  style: FlutterFlowTheme.of(context).bodyMedium
                                      .override(
                                        fontFamily: 'SFPRO',
                                        letterSpacing: 0.0,
                                      ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  'Company Phone - ${containerBookRecord?.bcnum?.toString()}',
                                  style: FlutterFlowTheme.of(context).bodyMedium
                                      .override(
                                        fontFamily: 'SFPRO',
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ].divide(SizedBox(width: 12)),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Icon(
                            Icons.location_on,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 20,
                          ),
                          Expanded(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Pickup Location - ${containerBookRecord?.bpick}',
                                  style: FlutterFlowTheme.of(context).bodyMedium
                                      .override(
                                        fontFamily: 'SFPRO',
                                        letterSpacing: 0.0,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ].divide(SizedBox(width: 12)),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).primaryBackground,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(12),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Pay Amount To\nConfirm Booking',
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          fontFamily: 'SFPRO',
                                          color: FlutterFlowTheme.of(
                                            context,
                                          ).secondaryText,
                                          fontSize: 9,
                                          letterSpacing: 0.0,
                                        ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  if (containerBookRecord?.isamountpaid == true)
                                    Text(
                                      'Payment Status: Paid ✓',
                                      style: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: FlutterFlowTheme.of(
                                              context,
                                            ).success,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                ],
                              ),
                              if (containerBookRecord?.isamountpaid == false)
                                FFButtonWidget(
                                  onPressed: () async {
                                    var _shouldSetState = false;
                                    await processRazorpayPayment(
                                      context,
                                      amount: containerBookRecord!.bprice
                                          .round(),
                                      currency: 'INR',
                                      onReceivedResponse: (paymentId) =>
                                          safeSetState(
                                            () => _model.razorpayPaymentId =
                                                paymentId,
                                          ),
                                    );

                                    _shouldSetState = true;
                                    if (_model.razorpayPaymentId != null &&
                                        _model.razorpayPaymentId != '') {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Payment Successfull, Thank you',
                                            style: TextStyle(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primaryText,
                                            ),
                                          ),
                                          duration: Duration(
                                            milliseconds: 4000,
                                          ),
                                          backgroundColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondary,
                                        ),
                                      );
                                    } else {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Payment Failed, Please try again later',
                                            style: TextStyle(
                                              color: FlutterFlowTheme.of(
                                                context,
                                              ).primaryText,
                                            ),
                                          ),
                                          duration: Duration(
                                            milliseconds: 4000,
                                          ),
                                          backgroundColor: FlutterFlowTheme.of(
                                            context,
                                          ).secondary,
                                        ),
                                      );
                                      if (_shouldSetState) safeSetState(() {});
                                      return;
                                    }

                                    await containerBookRecord!.reference.update(
                                      createBookRecordData(isamountpaid: true),
                                    );
                                    if (_shouldSetState) safeSetState(() {});
                                  },
                                  text: 'Pay Now',
                                  options: FFButtonOptions(
                                    height: 30,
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
                                    color: FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          fontFamily: 'SFPRO',
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                        ),
                                    elevation: 0,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
                      child: Text(
                        'Your yacht is ready. We look forward to welcoming you aboard.',
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).labelSmall.override(
                          fontFamily: 'SFPRO',
                          color: FlutterFlowTheme.of(context).secondaryText,
                          fontSize: 11,
                          letterSpacing: 0.0,
                        ),
                      ),
                    ),
                  ].divide(SizedBox(height: 16)),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
