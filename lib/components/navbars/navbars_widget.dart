import '/auth/base_auth_user_provider.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'navbars_model.dart';
export 'navbars_model.dart';

/// Create a reusable custom bottom navigation bar component for a luxury
/// yacht booking app.
///
/// Height: 72px
/// Background: white with subtle top shadow.
/// 3 evenly spaced tabs with icon and label vertically aligned.
///
/// Tab 1:
/// Icon: explore
/// Label: Explore
///
/// Tab 2:
/// Icon: directions_boat_filled
/// Label: Trips
///
/// Tab 3:
/// Icon: person_outline
/// Label: Profile
///
/// Selected state:
/// Icon and text color navy (#0F2C4C), semi-bold text.
/// Unselected state:
/// Light grey (#9CA3AF).
///
/// Add smooth color transition animation (200ms ease in out).
/// Modern, minimal, premium design.
class NavbarsWidget extends StatefulWidget {
  const NavbarsWidget({super.key});

  @override
  State<NavbarsWidget> createState() => _NavbarsWidgetState();
}

class _NavbarsWidgetState extends State<NavbarsWidget> {
  late NavbarsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NavbarsModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return SafeArea(
      child: Container(
        width: double.infinity,
        height: 72,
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
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16, 8, 16, 8),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  FFAppState().navIndex = 0;

                  context.goNamed(ExploreWidget.routeName);
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.explore,
                      color: FFAppState().navIndex == 0
                          ? Color(0xFF0F4D92)
                          : Color(0xFF808080),
                      size: 24,
                    ),
                    Text(
                      'Explore',
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                        fontFamily: 'SFPRO',
                        color: valueOrDefault<Color>(
                          FFAppState().navIndex == 0
                              ? Color(0xFF0F4D92)
                              : Color(0xFF808080),
                          Colors.black,
                        ),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ].divide(SizedBox(height: 4)),
                ),
              ),
              InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  FFAppState().navIndex = 1;

                  context.goNamed(TripsLogedWidget.routeName);
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.directions_boat_filled,
                      color: FFAppState().navIndex == 1
                          ? Color(0xFF0F4D92)
                          : Color(0xFF808080),
                      size: 24,
                    ),
                    Text(
                      'Trips',
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                        fontFamily: 'SFPRO',
                        color: FFAppState().navIndex == 1
                            ? Color(0xFF0F4D92)
                            : Color(0xFF808080),
                        letterSpacing: 0.0,
                      ),
                    ),
                  ].divide(SizedBox(height: 4)),
                ),
              ),
              if (loggedIn)
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    FFAppState().navIndex = 2;

                    context.goNamed(ProfileWidget.routeName);
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.person_outline,
                        color: FFAppState().navIndex == 2
                            ? Color(0xFF0F4D92)
                            : Color(0xFF808080),
                        size: 24,
                      ),
                      Text(
                        'Profile',
                        style: FlutterFlowTheme.of(context).labelSmall.override(
                          fontFamily: 'SFPRO',
                          color: FFAppState().navIndex == 2
                              ? Color(0xFF0F4D92)
                              : Color(0xFF808080),
                          letterSpacing: 0.0,
                        ),
                      ),
                    ].divide(SizedBox(height: 4)),
                  ),
                ),
            ].divide(SizedBox(width: 25)),
          ),
        ),
      ),
    );
  }
}
