import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'termsandprivacy_model.dart';
export 'termsandprivacy_model.dart';

/// privacy policy page
///
class TermsandprivacyWidget extends StatefulWidget {
  const TermsandprivacyWidget({super.key});

  static String routeName = 'termsandprivacy';
  static String routePath = '/termsandprivacy';

  @override
  State<TermsandprivacyWidget> createState() => _TermsandprivacyWidgetState();
}

class _TermsandprivacyWidgetState extends State<TermsandprivacyWidget> {
  late TermsandprivacyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TermsandprivacyModel());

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
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 20,
            borderWidth: 1,
            buttonSize: 40,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 24,
            ),
            onPressed: () async {
              context.safePop();
            },
          ),
          title: Text(
            'Privacy Policy',
            style: FlutterFlowTheme.of(context).titleLarge.override(
              fontFamily: 'SFPRO',
              letterSpacing: 0.0,
              fontWeight: FontWeight.w600,
            ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(24, 0, 24, 24),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Terms and Condition',
                    style: FlutterFlowTheme.of(context).headlineMedium.override(
                      fontFamily: 'SFPRO',
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Information We Collect',
                        style: FlutterFlowTheme.of(context).titleMedium
                            .override(
                              fontFamily: 'SFPRO',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        'We collect information you provide directly to us, such as when you create an account, make a purchase, or contact us for support. This may include your name, email address, phone number, and payment information.',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SFPRO',
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                      ),
                    ].divide(SizedBox(height: 16)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'How We Use Your Information',
                        style: FlutterFlowTheme.of(context).titleMedium
                            .override(
                              fontFamily: 'SFPRO',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        'We use the information we collect to provide, maintain, and improve our services, process transactions, send you technical notices and support messages, and communicate with you about products, services, and promotional offers.',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SFPRO',
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                      ),
                    ].divide(SizedBox(height: 16)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Information Sharing',
                        style: FlutterFlowTheme.of(context).titleMedium
                            .override(
                              fontFamily: 'SFPRO',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        'We do not sell, trade, or otherwise transfer your personal information to third parties without your consent, except as described in this policy. We may share your information with trusted service providers who assist us in operating our app and conducting our business.',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SFPRO',
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                      ),
                    ].divide(SizedBox(height: 16)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Data Security',
                        style: FlutterFlowTheme.of(context).titleMedium
                            .override(
                              fontFamily: 'SFPRO',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        'We implement appropriate security measures to protect your personal information against unauthorized access, alteration, disclosure, or destruction. However, no method of transmission over the internet is 100% secure.',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SFPRO',
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                      ),
                    ].divide(SizedBox(height: 16)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Rights',
                        style: FlutterFlowTheme.of(context).titleMedium
                            .override(
                              fontFamily: 'SFPRO',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        'You have the right to access, update, or delete your personal information. You may also opt out of certain communications from us. To exercise these rights, please contact us using the information provided below.',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SFPRO',
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                      ),
                    ].divide(SizedBox(height: 16)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Cookies and Tracking',
                        style: FlutterFlowTheme.of(context).titleMedium
                            .override(
                              fontFamily: 'SFPRO',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        'We use cookies and similar tracking technologies to enhance your experience, analyze usage patterns, and personalize content. You can control cookie settings through your browser preferences.',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SFPRO',
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                      ),
                    ].divide(SizedBox(height: 16)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Children\'s Privacy',
                        style: FlutterFlowTheme.of(context).titleMedium
                            .override(
                              fontFamily: 'SFPRO',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        'Our service is not intended for children under 13 years of age. We do not knowingly collect personal information from children under 13. If you are a parent or guardian and believe your child has provided us with personal information, please contact us.',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SFPRO',
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                      ),
                    ].divide(SizedBox(height: 16)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Changes to This Policy',
                        style: FlutterFlowTheme.of(context).titleMedium
                            .override(
                              fontFamily: 'SFPRO',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        'We may update this privacy policy from time to time. We will notify you of any changes by posting the new policy on this page and updating the \'Last updated\' date at the top of this policy.',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SFPRO',
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                      ),
                    ].divide(SizedBox(height: 16)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Contact Us',
                        style: FlutterFlowTheme.of(context).titleMedium
                            .override(
                              fontFamily: 'SFPRO',
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        'If you have any questions about this privacy policy or our privacy practices, please contact us at:',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SFPRO',
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                      ),
                      Text(
                        'Email: nandaluxuryyachts@gmail.com\nPhone: +91 7400322361\n',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'SFPRO',
                          color: FlutterFlowTheme.of(context).primary,
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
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
  }
}
