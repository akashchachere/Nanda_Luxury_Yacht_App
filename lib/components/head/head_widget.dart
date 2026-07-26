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

import 'head_model.dart';
export 'head_model.dart';

/// Design a premium mobile app header component for a luxury yacht booking
/// app.
///
/// The component should include:
/// - A personalized greeting text like "Welcome aboard, Vens"
/// - A bold headline: "Find Your Perfect Yacht Experience"
/// - A subtle subtitle: "Luxury sailing, parties & private charters"
/// - A small yacht / wave icon for branding
/// - Clean white background
/// - Premium spacing, no search bar
/// - Rounded corners optional
/// - Looks minimal, modern, and high-end (Airbnb / Boatsetter style)
///
/// Do not include any input fields or search bars.
/// This is the header after app launch.
class HeadWidget extends StatefulWidget {
  const HeadWidget({super.key});

  @override
  State<HeadWidget> createState() => _HeadWidgetState();
}

class _HeadWidgetState extends State<HeadWidget> {
  late HeadModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HeadModel());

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
      child: Container(
        width: double.infinity,
        height: 100,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          boxShadow: [
            BoxShadow(
              blurRadius: 2,
              color: Color(0x1A000000),
              offset: Offset(0, 1),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(20, 24, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(color: Colors.transparent),
                        child: Icon(
                          Icons.sailing,
                          color: Color(0xFF2C3E50),
                          size: 20,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Nanda Luxury Yachts',
                            style: FlutterFlowTheme.of(context).titleMedium
                                .override(
                                  fontFamily: 'SFPRO',
                                  color: Color(0xFF2C3E50),
                                  fontSize: 18,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          Container(
                            width: 40,
                            height: 1,
                            decoration: BoxDecoration(color: Color(0xFFD4AF37)),
                          ),
                        ],
                      ),
                    ].divide(SizedBox(width: 12)),
                  ),
                  if (loggedIn)
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: Color(0xFFE8E8E8), width: 1),
                      ),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          context.pushNamed(UserprofileWidget.routeName);
                        },
                        child: Icon(
                          Icons.person_outline,
                          color: Color(0xFF2C3E50),
                          size: 18,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
