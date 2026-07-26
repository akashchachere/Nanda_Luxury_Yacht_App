import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/bookingmodal_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_toggle_icon.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';

import 'vendordashboard_model.dart';
export 'vendordashboard_model.dart';

/// Create a modern and responsive Vendor Dashboard screen for the "Nanda
/// Luxury Yachts" application.
///
/// This dashboard should be designed specifically for yacht vendors to manage
/// their listings, bookings, and account information.
///
/// **Key Features to Include:**
///
/// 1. **Welcome Header:** Show vendor's name and a greeting message like
/// “Welcome back, [Vendor Name]”.
///
/// 2. **Yacht Summary Cards:** Display cards showing:
///    - Total Yachts Listed
///    - Active Bookings
///    - Total Earnings
///    - Upcoming Bookings
///
/// 3. **Yacht Listings Section:** A scrollable list of yachts posted by the
/// vendor, each card should show:
///    - Yacht Name
///    - Image
///    - Status (Available / Booked)
///    - Edit and Delete buttons
///
/// 4. **Booking Requests Section:** A list of current or pending booking
/// requests with:
///    - Customer Name
///    - Yacht Booked
///    - Dates
///    - Approve / Reject buttons
///
/// 5. **Navigation Menu (Optional):**
///    - Dashboard
///    - Add New Yacht
///    - My Bookings
///    - Account Settings
///    - Logout
///
/// 6. **Design Aesthetic:**
///    - Use clean, luxury-style colors (navy blue, gold, white)
///    - Rounded cards, shadows, elegant fonts
///
/// **Responsiveness:** Should work on mobile first, but keep elements grouped
/// for possible tablet view in future.
class VendordashboardWidget extends StatefulWidget {
  const VendordashboardWidget({super.key});

  static String routeName = 'vendordashboard';
  static String routePath = '/vendordashboard';

  @override
  State<VendordashboardWidget> createState() => _VendordashboardWidgetState();
}

class _VendordashboardWidgetState extends State<VendordashboardWidget> {
  late VendordashboardModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VendordashboardModel());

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

    return StreamBuilder<List<BookRecord>>(
      stream:
          queryBookRecord(
            queryBuilder: (bookRecord) => bookRecord
                .where('vendorid', isEqualTo: currentUserUid)
                .where('status', isEqualTo: 'pending')
                .orderBy('createdAt', descending: true),
            limit: 1,
          )..listen((snapshot) {
            List<BookRecord> vendordashboardBookRecordList = snapshot;
            if (_model.vendordashboardPreviousSnapshot != null &&
                !const ListEquality(BookRecordDocumentEquality()).equals(
                  vendordashboardBookRecordList,
                  _model.vendordashboardPreviousSnapshot,
                )) {
              () async {
                _model.bookList = await queryBookRecordOnce(
                  queryBuilder: (bookRecord) =>
                      bookRecord.where('status', isEqualTo: 'pending'),
                  limit: 1,
                );
                if (((_model.bookList != null &&
                            (_model.bookList)!.isNotEmpty) ==
                        true) &&
                    (FFAppState().isRinging == false)) {
                  FFAppState().isRinging = true;
                  FFAppState().activeBookingRef =
                      _model.bookList?.firstOrNull?.reference;
                  _model.soundPlayer ??= AudioPlayer();
                  if (_model.soundPlayer!.playing) {
                    await _model.soundPlayer!.stop();
                  }
                  _model.soundPlayer!.setVolume(1);
                  _model.soundPlayer!
                      .setAsset('assets/audios/books.mp3')
                      .then((_) => _model.soundPlayer!.play());

                  await showModalBottomSheet(
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    enableDrag: false,
                    context: context,
                    builder: (context) {
                      return GestureDetector(
                        onTap: () {
                          FocusScope.of(context).unfocus();
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        child: Padding(
                          padding: MediaQuery.viewInsetsOf(context),
                          child: BookingmodalWidget(
                            bookingDoc: FFAppState().activeBookingRef!,
                          ),
                        ),
                      );
                    },
                  ).then((value) => safeSetState(() {}));
                } else {
                  FFAppState().isRinging = false;
                  FFAppState().activeBookingRef = null;
                  _model.soundPlayer?.stop();
                }

                safeSetState(() {});
              }();
            }
            _model.vendordashboardPreviousSnapshot = snapshot;
          }),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: Color(0xFF0A1A2A),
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
        List<BookRecord> vendordashboardBookRecordList = snapshot.data!;

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: Color(0xFF0A1A2A),
            body: SafeArea(
              top: true,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16, 16, 16, 24),
                child: SingleChildScrollView(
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
                              AuthUserStreamWidget(
                                builder: (context) => Text(
                                  valueOrDefault(
                                    currentUserDocument?.firstName,
                                    '',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .override(
                                        fontFamily: 'SFPRO',
                                        color: Colors.white,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ),
                              Text(
                                'Manage your luxury yacht listings and bookings',
                                style: FlutterFlowTheme.of(context).bodyMedium
                                    .override(
                                      fontFamily: 'SFPRO',
                                      color: Color(0xFFD0D0D0),
                                      letterSpacing: 0.0,
                                    ),
                              ),
                            ],
                          ),
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: Color(0xFF1E293B),
                              image: DecorationImage(
                                fit: BoxFit.cover,
                                image: const AssetImage('assets/images/nanda-removebg.png'),
                              ),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Color(0xFFCBA135),
                                width: 2,
                              ),
                            ),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(ProfileWidget.routeName);
                              },
                              child: Icon(
                                Icons.person_4_sharp,
                                color: Color(0xFFF5F1F1),
                                size: 24,
                              ),
                            ),
                          ),
                        ],
                      ),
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
                                    color: Color(0x40000000),
                                    offset: Offset(0, 4),
                                  ),
                                ],
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF1E293B),
                                    Color(0xFF0F172A),
                                  ],
                                  stops: [0, 1],
                                  begin: AlignmentDirectional(1, 1),
                                  end: AlignmentDirectional(-1, -1),
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.directions_boat,
                                      color: Color(0xFFCBA135),
                                      size: 32,
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                        0,
                                        8,
                                        0,
                                        4,
                                      ),
                                      child: FutureBuilder<int>(
                                        future: queryYachtsRecordCount(
                                          queryBuilder: (yachtsRecord) =>
                                              yachtsRecord.where(
                                                'vendorid',
                                                isEqualTo: currentUserUid,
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
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).primary,
                                                  size: 50,
                                                ),
                                              ),
                                            );
                                          }
                                          int textCount = snapshot.data!;

                                          return Text(
                                            valueOrDefault<String>(
                                              textCount.toString(),
                                              'count',
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .headlineSmall
                                                .override(
                                                  fontFamily: 'SFPRO',
                                                  color: Colors.white,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          );
                                        },
                                      ),
                                    ),
                                    Text(
                                      'Total Yachts',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFFD0D0D0),
                                            letterSpacing: 0.0,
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
                                    color: Color(0x40000000),
                                    offset: Offset(0, 4),
                                  ),
                                ],
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF1E293B),
                                    Color(0xFF0F172A),
                                  ],
                                  stops: [0, 1],
                                  begin: AlignmentDirectional(1, 1),
                                  end: AlignmentDirectional(-1, -1),
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.calendar_today,
                                      color: Color(0xFFCBA135),
                                      size: 32,
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                        0,
                                        8,
                                        0,
                                        4,
                                      ),
                                      child: FutureBuilder<int>(
                                        future: queryBookRecordCount(
                                          queryBuilder: (bookRecord) =>
                                              bookRecord.where(
                                                'vendorid',
                                                isEqualTo: currentUserUid,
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
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).primary,
                                                  size: 50,
                                                ),
                                              ),
                                            );
                                          }
                                          int textCount = snapshot.data!;

                                          return Text(
                                            textCount.toString(),
                                            style: FlutterFlowTheme.of(context)
                                                .headlineSmall
                                                .override(
                                                  fontFamily: 'SFPRO',
                                                  color: Colors.white,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          );
                                        },
                                      ),
                                    ),
                                    Text(
                                      'Active Bookings',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFFD0D0D0),
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 16)),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: StreamBuilder<List<BookRecord>>(
                              stream: queryBookRecord(
                                queryBuilder: (bookRecord) => bookRecord.where(
                                  'usid',
                                  isEqualTo: currentUserUid,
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
                                        color: FlutterFlowTheme.of(
                                          context,
                                        ).primary,
                                        size: 50,
                                      ),
                                    ),
                                  );
                                }
                                List<BookRecord> containerBookRecordList =
                                    snapshot.data!;

                                return Container(
                                  width: 100,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        blurRadius: 10,
                                        color: Color(0x40000000),
                                        offset: Offset(0, 4),
                                      ),
                                    ],
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFF1E293B),
                                        Color(0xFF0F172A),
                                      ],
                                      stops: [0, 1],
                                      begin: AlignmentDirectional(1, 1),
                                      end: AlignmentDirectional(-1, -1),
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.currency_rupee,
                                          color: Color(0xFFCBA135),
                                          size: 32,
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                0,
                                                8,
                                                0,
                                                4,
                                              ),
                                          child: Text(
                                            valueOrDefault<String>(
                                              _model.te?.toString(),
                                              'Earnings',
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .headlineSmall
                                                .override(
                                                  fontFamily: 'SFPRO',
                                                  color: Colors.white,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                        ),
                                        Text(
                                          'Total Earnings',
                                          textAlign: TextAlign.center,
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                fontFamily: 'SFPRO',
                                                color: Color(0xFFD0D0D0),
                                                letterSpacing: 0.0,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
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
                                    color: Color(0x40000000),
                                    offset: Offset(0, 4),
                                  ),
                                ],
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF1E293B),
                                    Color(0xFF0F172A),
                                  ],
                                  stops: [0, 1],
                                  begin: AlignmentDirectional(1, 1),
                                  end: AlignmentDirectional(-1, -1),
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(16),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.event_available,
                                      color: Color(0xFFCBA135),
                                      size: 32,
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                        0,
                                        8,
                                        0,
                                        4,
                                      ),
                                      child: FutureBuilder<int>(
                                        future: queryBookRecordCount(
                                          queryBuilder: (bookRecord) =>
                                              bookRecord.where(
                                                'vendorid',
                                                isEqualTo: currentUserUid,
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
                                                  color: FlutterFlowTheme.of(
                                                    context,
                                                  ).primary,
                                                  size: 50,
                                                ),
                                              ),
                                            );
                                          }
                                          int textCount = snapshot.data!;

                                          return Text(
                                            '0',
                                            style: FlutterFlowTheme.of(context)
                                                .headlineSmall
                                                .override(
                                                  fontFamily: 'SFPRO',
                                                  color: Colors.white,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          );
                                        },
                                      ),
                                    ),
                                    Text(
                                      'Upcoming Bookings',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFFD0D0D0),
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ].divide(SizedBox(width: 16)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Add Bank Details',
                                style: FlutterFlowTheme.of(context).titleLarge
                                    .override(
                                      fontFamily: 'SFPRO',
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              if (valueOrDefault<bool>(
                                    currentUserDocument?.bankdetailsadded,
                                    false,
                                  ) ==
                                  false)
                                AuthUserStreamWidget(
                                  builder: (context) => FFButtonWidget(
                                    onPressed: () async {
                                      context.pushNamed(
                                        VendorsettlementWidget.routeName,
                                      );
                                    },
                                    text: 'Add',
                                    icon: FaIcon(
                                      FontAwesomeIcons.solidBuilding,
                                      size: 20,
                                    ),
                                    options: FFButtonOptions(
                                      height: 36,
                                      padding: EdgeInsetsDirectional.fromSTEB(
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
                                      iconColor: Color(0xFF0A1A2A),
                                      color: Color(0xFFCBA135),
                                      textStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF0A1A2A),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                          ),
                                      elevation: 0,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              if (valueOrDefault<bool>(
                                    currentUserDocument?.bankdetailsadded,
                                    false,
                                  ) ==
                                  true)
                                AuthUserStreamWidget(
                                  builder: (context) => InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'To Update bank details contact admin',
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
                                          ).primaryBackground,
                                        ),
                                      );
                                    },
                                    child: Text(
                                      '✔ Details Added',
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Colors.white,
                                            fontSize: 14,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'My Yacht Listings',
                                style: FlutterFlowTheme.of(context).titleLarge
                                    .override(
                                      fontFamily: 'SFPRO',
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              FFButtonWidget(
                                onPressed: () async {
                                  context.pushNamed(
                                    YachtaddvendorWidget.routeName,
                                  );
                                },
                                text: 'Add New',
                                icon: Icon(Icons.add, size: 20),
                                options: FFButtonOptions(
                                  height: 36,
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
                                  iconColor: Color(0xFF0A1A2A),
                                  color: Color(0xFFCBA135),
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'SFPRO',
                                        color: Color(0xFF0A1A2A),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                  elevation: 0,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ],
                          ),
                          StreamBuilder<List<YachtsRecord>>(
                            stream: queryYachtsRecord(
                              queryBuilder: (yachtsRecord) => yachtsRecord
                                  .where('vendorid', isEqualTo: currentUserUid),
                            ),
                            builder: (context, snapshot) {
                              // Customize what your widget looks like when it's loading.
                              if (!snapshot.hasData) {
                                return Center(
                                  child: SizedBox(
                                    width: 50,
                                    height: 50,
                                    child: SpinKitWanderingCubes(
                                      color: FlutterFlowTheme.of(
                                        context,
                                      ).primary,
                                      size: 50,
                                    ),
                                  ),
                                );
                              }
                              List<YachtsRecord> containerYachtsRecordList =
                                  snapshot.data!;

                              return Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Color(0xFF1E293B),
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 10,
                                      color: Color(0x40000000),
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ListView(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  scrollDirection: Axis.vertical,
                                  children: [
                                    StreamBuilder<List<YachtsRecord>>(
                                      stream: queryYachtsRecord(
                                        queryBuilder: (yachtsRecord) =>
                                            yachtsRecord.where(
                                              'vendorid',
                                              isEqualTo: currentUserUid,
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
                                                color: FlutterFlowTheme.of(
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

                                        return ListView.builder(
                                          padding: EdgeInsets.zero,
                                          shrinkWrap: true,
                                          scrollDirection: Axis.vertical,
                                          itemCount:
                                              listViewYachtsRecordList.length,
                                          itemBuilder: (context, listViewIndex) {
                                            final listViewYachtsRecord =
                                                listViewYachtsRecordList[listViewIndex];
                                            return Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  child: Image.network(
                                                    listViewYachtsRecord
                                                        .ok
                                                        .firstOrNull!,
                                                    width: 100,
                                                    height: 80,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Text(
                                                            listViewYachtsRecord
                                                                .yname,
                                                            style:
                                                                FlutterFlowTheme.of(
                                                                  context,
                                                                ).titleMedium.override(
                                                                  fontFamily:
                                                                      'SFPRO',
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                          ),
                                                        ],
                                                      ),
                                                      Padding(
                                                        padding:
                                                            EdgeInsetsDirectional.fromSTEB(
                                                              0,
                                                              4,
                                                              0,
                                                              0,
                                                            ),
                                                        child: Text(
                                                          listViewYachtsRecord
                                                              .ydesc,
                                                          style:
                                                              FlutterFlowTheme.of(
                                                                context,
                                                              ).bodyMedium.override(
                                                                fontFamily:
                                                                    'SFPRO',
                                                                color: Color(
                                                                  0xFFD0D0D0,
                                                                ),
                                                                letterSpacing:
                                                                    0.0,
                                                              ),
                                                        ),
                                                      ),
                                                      Text(
                                                        '₹${listViewYachtsRecord.yprice.toString()}per day',
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                  context,
                                                                ).bodyLarge
                                                                .override(
                                                                  fontFamily:
                                                                      'SFPRO',
                                                                  color: Color(
                                                                    0xFFF4F1F1,
                                                                  ),
                                                                  fontSize: 15,
                                                                  letterSpacing:
                                                                      0.0,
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
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                          children: [
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional.fromSTEB(
                                                                    8,
                                                                    0,
                                                                    8,
                                                                    0,
                                                                  ),
                                                              child: FlutterFlowIconButton(
                                                                borderRadius:
                                                                    18,
                                                                buttonSize: 36,
                                                                fillColor: Color(
                                                                  0xFF334155,
                                                                ),
                                                                icon: Icon(
                                                                  Icons.delete,
                                                                  color: Color(
                                                                    0xFFEF4444,
                                                                  ),
                                                                  size: 18,
                                                                ),
                                                                onPressed: () async {
                                                                  await listViewYachtsRecord
                                                                      .reference
                                                                      .delete();
                                                                },
                                                              ),
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional.fromSTEB(
                                                                    8,
                                                                    0,
                                                                    8,
                                                                    0,
                                                                  ),
                                                              child: FlutterFlowIconButton(
                                                                borderRadius:
                                                                    18,
                                                                buttonSize: 36,
                                                                fillColor: Color(
                                                                  0xFF334155,
                                                                ),
                                                                icon: Icon(
                                                                  Icons
                                                                      .edit_square,
                                                                  color: Color(
                                                                    0xFFEF4444,
                                                                  ),
                                                                  size: 18,
                                                                ),
                                                                onPressed: () async {
                                                                  context.pushNamed(
                                                                    YachteditWidget
                                                                        .routeName,
                                                                    queryParameters: {
                                                                      'yachtrefs': serializeParam(
                                                                        listViewYachtsRecord
                                                                            .reference,
                                                                        ParamType
                                                                            .DocumentReference,
                                                                      ),
                                                                    }.withoutNulls,
                                                                  );
                                                                },
                                                              ),
                                                            ),
                                                            ToggleIcon(
                                                              onPressed: () async {
                                                                await listViewYachtsRecord
                                                                    .reference
                                                                    .update({
                                                                      ...mapToFirestore({
                                                                        'isAvailable':
                                                                            !listViewYachtsRecord.isAvailable,
                                                                      }),
                                                                    });

                                                                await listViewYachtsRecord
                                                                    .reference
                                                                    .update(
                                                                      createYachtsRecordData(
                                                                        isAvailable:
                                                                            true,
                                                                      ),
                                                                    );
                                                              },
                                                              value: listViewYachtsRecord
                                                                  .isAvailable,
                                                              onIcon: Icon(
                                                                Icons.check_box,
                                                                color:
                                                                    FlutterFlowTheme.of(
                                                                      context,
                                                                    ).primary,
                                                                size: 24,
                                                              ),
                                                              offIcon: Icon(
                                                                Icons
                                                                    .check_box_outline_blank,
                                                                color: FlutterFlowTheme.of(
                                                                  context,
                                                                ).secondaryText,
                                                                size: 24,
                                                              ),
                                                            ),
                                                            ToggleIcon(
                                                              onPressed: () async {
                                                                await listViewYachtsRecord
                                                                    .reference
                                                                    .update({
                                                                      ...mapToFirestore({
                                                                        'isAvailable':
                                                                            !listViewYachtsRecord.isAvailable,
                                                                      }),
                                                                    });

                                                                await listViewYachtsRecord
                                                                    .reference
                                                                    .update(
                                                                      createYachtsRecordData(
                                                                        isAvailable:
                                                                            false,
                                                                      ),
                                                                    );
                                                              },
                                                              value: listViewYachtsRecord
                                                                  .isAvailable,
                                                              onIcon: Icon(
                                                                Icons.close,
                                                                color:
                                                                    FlutterFlowTheme.of(
                                                                      context,
                                                                    ).primary,
                                                                size: 24,
                                                              ),
                                                              offIcon: Icon(
                                                                Icons
                                                                    .check_box_outline_blank,
                                                                color: FlutterFlowTheme.of(
                                                                  context,
                                                                ).secondaryText,
                                                                size: 24,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ].divide(SizedBox(width: 16)),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ].divide(SizedBox(height: 16)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Booking Requests',
                            style: FlutterFlowTheme.of(context).titleLarge
                                .override(
                                  fontFamily: 'SFPRO',
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          StreamBuilder<List<BookRecord>>(
                            stream: queryBookRecord(
                              queryBuilder: (bookRecord) => bookRecord
                                  .where('vendorid', isEqualTo: currentUserUid)
                                  .where('status', isEqualTo: 'pending')
                                  .orderBy('createdAt', descending: true),
                            ),
                            builder: (context, snapshot) {
                              // Customize what your widget looks like when it's loading.
                              if (!snapshot.hasData) {
                                return Center(
                                  child: SizedBox(
                                    width: 50,
                                    height: 50,
                                    child: SpinKitWanderingCubes(
                                      color: FlutterFlowTheme.of(
                                        context,
                                      ).primary,
                                      size: 50,
                                    ),
                                  ),
                                );
                              }
                              List<BookRecord> containerBookRecordList =
                                  snapshot.data!;

                              return Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Color(0xFF1E293B),
                                  boxShadow: [
                                    BoxShadow(
                                      blurRadius: 10,
                                      color: Color(0x40000000),
                                      offset: Offset(0, 4),
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: StreamBuilder<List<BookRecord>>(
                                  stream:
                                      queryBookRecord(
                                        queryBuilder: (bookRecord) =>
                                            bookRecord.where(
                                              'vendorid',
                                              isEqualTo: currentUserUid,
                                            ),
                                      )..listen((snapshot) {
                                        List<BookRecord>
                                        listViewBookRecordList = snapshot;
                                        if (_model.listViewPreviousSnapshot !=
                                                null &&
                                            !const ListEquality(
                                              BookRecordDocumentEquality(),
                                            ).equals(
                                              listViewBookRecordList,
                                              _model.listViewPreviousSnapshot,
                                            )) {
                                          () async {
                                            _model.te = 0.0;
                                            safeSetState(() {});
                                            for (
                                              int loop1Index = 0;
                                              loop1Index <
                                                  listViewBookRecordList.length;
                                              loop1Index++
                                            ) {
                                              final currentLoop1Item =
                                                  listViewBookRecordList[loop1Index];
                                              _model.te =
                                                  _model.te! +
                                                  currentLoop1Item
                                                      .vendorearning;
                                              safeSetState(() {});
                                            }

                                            safeSetState(() {});
                                          }();
                                        }
                                        _model.listViewPreviousSnapshot =
                                            snapshot;
                                      }),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50,
                                          height: 50,
                                          child: SpinKitWanderingCubes(
                                            color: FlutterFlowTheme.of(
                                              context,
                                            ).primary,
                                            size: 50,
                                          ),
                                        ),
                                      );
                                    }
                                    List<BookRecord> listViewBookRecordList =
                                        snapshot.data!;

                                    return ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount: listViewBookRecordList.length,
                                      itemBuilder: (context, listViewIndex) {
                                        final listViewBookRecord =
                                            listViewBookRecordList[listViewIndex];
                                        return Column(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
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
                                                          7,
                                                          7,
                                                          0,
                                                          0,
                                                        ),
                                                    child: Icon(
                                                      Icons.face,
                                                      color: Color(0xFFF7F5F5),
                                                      size: 24,
                                                    ),
                                                  ),
                                                ),
                                                Align(
                                                  alignment:
                                                      AlignmentDirectional(
                                                        -1,
                                                        -1,
                                                      ),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0,
                                                          8,
                                                          150,
                                                          0,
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
                                                        await showDialog(
                                                          context: context,
                                                          builder: (alertDialogContext) {
                                                            return AlertDialog(
                                                              title: Text(
                                                                'User Details',
                                                              ),
                                                              content: Text(
                                                                'User phone -${listViewBookRecord.uphone}              User email -${listViewBookRecord.uemail}                  No of Guests -${listViewBookRecord.nog.toString()}',
                                                              ),
                                                              actions: [
                                                                TextButton(
                                                                  onPressed: () =>
                                                                      Navigator.pop(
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
                                                      },
                                                      child: Text(
                                                        listViewBookRecord
                                                            .fullname,
                                                        style:
                                                            FlutterFlowTheme.of(
                                                                  context,
                                                                ).titleMedium
                                                                .override(
                                                                  fontFamily:
                                                                      'SFPRO',
                                                                  color: Colors
                                                                      .white,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                Text(
                                                  'No Of Days ${listViewBookRecord.nod.toString()}',
                                                  style:
                                                      FlutterFlowTheme.of(
                                                        context,
                                                      ).bodyMedium.override(
                                                        fontFamily: 'SFPRO',
                                                        color: Color(
                                                          0xFFF6F5F1,
                                                        ),
                                                        letterSpacing: 0.0,
                                                        fontWeight:
                                                            FontWeight.w500,
                                                      ),
                                                ),
                                              ],
                                            ),
                                            Align(
                                              alignment: AlignmentDirectional(
                                                1,
                                                1,
                                              ),
                                              child: Text(
                                                'Price -${listViewBookRecord.vendorearning.toString()}',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFFF4EFEF),
                                                      fontSize: 16,
                                                      letterSpacing: 0.0,
                                                    ),
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    4,
                                                    0,
                                                    0,
                                                  ),
                                              child: AutoSizeText(
                                                '${listViewBookRecord.chkinDate}-${listViewBookRecord.chkoutDate}',
                                                minFontSize: 10,
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFFD0D0D0),
                                                      letterSpacing: 0.0,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                        ].divide(SizedBox(height: 16)),
                      ),
                    ].divide(SizedBox(height: 24)),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
