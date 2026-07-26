import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'agreement_model.dart';
export 'agreement_model.dart';

/// Create a simple and professional Vendor Agreement component for a yacht
/// booking platform.
///
/// The component should include:
///
/// A short agreement text explaining that the vendor agrees to platform
/// terms, commission structure, booking policies, and responsibility for
/// accurate yacht details and capacity.
///
/// A clearly visible “I agree to the Vendor Terms & Conditions” checkbox
/// (unchecked by default).
///
/// The Continue / Submit button should remain disabled until the checkbox is
/// checked.
///
/// Clean, minimal design with good spacing and easy readability.
///
/// Use neutral colors matching a luxury yacht theme (white, navy blue, soft
/// grey).
///
/// Mobile-friendly and responsive.
///
/// The focus should be simplicity, trust, and clarity — no long legal text,
/// just a concise agreement confirmation.
class AgreementWidget extends StatefulWidget {
  const AgreementWidget({super.key});

  static String routeName = 'agreement';
  static String routePath = '/agreement';

  @override
  State<AgreementWidget> createState() => _AgreementWidgetState();
}

class _AgreementWidgetState extends State<AgreementWidget> {
  late AgreementModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AgreementModel());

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
        backgroundColor: Color(0xFFF8F9FA),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(24, 32, 24, 24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Vendor Agreement',
                              style: FlutterFlowTheme.of(context).headlineMedium
                                  .override(
                                    fontFamily: 'SFPRO',
                                    color: Color(0xFF1A365D),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            Text(
                              'Welcome to Nanda Luxury Yachts. Please review and accept the terms below to continue.',
                              style: FlutterFlowTheme.of(context).bodyMedium
                                  .override(
                                    fontFamily: 'SFPRO',
                                    color: Color(0xFF4A5568),
                                    letterSpacing: 0.0,
                                    lineHeight: 1.5,
                                  ),
                            ),
                          ].divide(SizedBox(height: 16)),
                        ),
                        Padding(
                          padding: EdgeInsets.all(24),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Color(0xFFE2E8F0),
                                width: 1,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: SingleChildScrollView(
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Agreement Summary',
                                      style: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF1A365D),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    0,
                                                    0,
                                                  ),
                                              child: Icon(
                                                Icons.circle,
                                                color: Color(0xFF4A5568),
                                                size: 6,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                'The Vendor must provide accurate business, identity, bank, and yacht-related details during registration.\nAll documents must be genuine, and any changes must be updated promptly in the app.',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFF4A5568),
                                                      letterSpacing: 0.0,
                                                      lineHeight: 1.5,
                                                    ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8)),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    0,
                                                    0,
                                                  ),
                                              child: Icon(
                                                Icons.circle,
                                                color: Color(0xFF4A5568),
                                                size: 6,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                'Vendor payouts are initiated within 24 hours after a booking is marked completed, on working days only.\nBookings completed on holidays or weekends are processed from the next working day.',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFF4A5568),
                                                      letterSpacing: 0.0,
                                                      lineHeight: 1.5,
                                                    ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8)),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    0,
                                                    0,
                                                  ),
                                              child: Icon(
                                                Icons.circle,
                                                color: Color(0xFF4A5568),
                                                size: 6,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                'Payout initiation depends on bank working days and payment system availability.\nActual credit timing may vary due to bank processing or payment gateway delays beyond platform control.',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFF4A5568),
                                                      letterSpacing: 0.0,
                                                      lineHeight: 1.5,
                                                    ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8)),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    0,
                                                    0,
                                                  ),
                                              child: Icon(
                                                Icons.circle,
                                                color: Color(0xFF4A5568),
                                                size: 6,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                'The platform is not responsible for delays caused by incorrect details, bank holidays, or system issues.\nIn case of internal delays, the Vendor will be informed with an updated payout timeline.',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFF4A5568),
                                                      letterSpacing: 0.0,
                                                      lineHeight: 1.5,
                                                    ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8)),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    0,
                                                    0,
                                                  ),
                                              child: Icon(
                                                Icons.circle,
                                                color: Color(0xFF4A5568),
                                                size: 6,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                'Payouts may be temporarily held in case of disputes, refunds, fraud suspicion, or chargebacks.\nRefunded or charged-back amounts may be adjusted from future payouts or recovered from the Vendor.',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFF4A5568),
                                                      letterSpacing: 0.0,
                                                      lineHeight: 1.5,
                                                    ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8)),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0,
                                                    8,
                                                    0,
                                                    0,
                                                  ),
                                              child: Icon(
                                                Icons.circle,
                                                color: Color(0xFF4A5568),
                                                size: 6,
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                'The Vendor must comply with all laws, safety standards, and provide services as described.\nThe platform may suspend or terminate accounts for violations, with valid payouts settled as per policy.',
                                                style:
                                                    FlutterFlowTheme.of(
                                                      context,
                                                    ).bodyMedium.override(
                                                      fontFamily: 'SFPRO',
                                                      color: Color(0xFF4A5568),
                                                      letterSpacing: 0.0,
                                                      lineHeight: 1.5,
                                                    ),
                                              ),
                                            ),
                                          ].divide(SizedBox(width: 8)),
                                        ),
                                      ].divide(SizedBox(height: 12)),
                                    ),
                                  ].divide(SizedBox(height: 20)),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.all(20),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Color(0xFFF7FAFC),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Color(0xFFE2E8F0),
                                width: 1,
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(12),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Theme(
                                    data: ThemeData(
                                      checkboxTheme: CheckboxThemeData(
                                        visualDensity: VisualDensity.compact,
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                      ),
                                      unselectedWidgetColor: Color(0xFF718096),
                                    ),
                                    child: Checkbox(
                                      value: _model.checkboxValue ??= false,
                                      onChanged: (newValue) async {
                                        safeSetState(
                                          () =>
                                              _model.checkboxValue = newValue!,
                                        );
                                      },
                                      side: (Color(0xFF718096) != null)
                                          ? BorderSide(
                                              width: 2,
                                              color: Color(0xFF718096)!,
                                            )
                                          : null,
                                      activeColor: Color(0xFF1A365D),
                                      checkColor: Colors.white,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      'I agree to the Vendor Terms & Conditions and confirm that all information provided is accurate',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'SFPRO',
                                            color: Color(0xFF2D3748),
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            lineHeight: 1.5,
                                          ),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 12)),
                              ),
                            ),
                          ),
                        ),
                      ].divide(SizedBox(height: 32)),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      if (_model.checkboxValue == true)
                        FFButtonWidget(
                          onPressed: () async {
                            context.safePop();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Terms and condition accepted',
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(
                                      context,
                                    ).primaryText,
                                  ),
                                ),
                                duration: Duration(milliseconds: 4000),
                                backgroundColor: FlutterFlowTheme.of(
                                  context,
                                ).secondary,
                              ),
                            );
                          },
                          text: 'Continue',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 52,
                            padding: EdgeInsets.all(8),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0,
                              0,
                              0,
                              0,
                            ),
                            color: Color(0xFF5893E4),
                            textStyle: FlutterFlowTheme.of(context).titleMedium
                                .override(
                                  font: GoogleFonts.openSans(
                                    fontWeight: FlutterFlowTheme.of(
                                      context,
                                    ).titleMedium.fontWeight,
                                    fontStyle: FlutterFlowTheme.of(
                                      context,
                                    ).titleMedium.fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(
                                    context,
                                  ).primaryBackground,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(
                                    context,
                                  ).titleMedium.fontWeight,
                                  fontStyle: FlutterFlowTheme.of(
                                    context,
                                  ).titleMedium.fontStyle,
                                ),
                            elevation: 0,
                            borderSide: BorderSide(
                              color: Colors.transparent,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      Text(
                        'By continuing, you acknowledge that you have read and understood our vendor agreement.',
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                          fontFamily: 'SFPRO',
                          color: Color(0xFF718096),
                          letterSpacing: 0.0,
                          lineHeight: 1.4,
                        ),
                      ),
                    ].divide(SizedBox(height: 16)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
