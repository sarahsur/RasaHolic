import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'onboard2_model.dart';
export 'onboard2_model.dart';

class Onboard2Widget extends StatefulWidget {
  const Onboard2Widget({super.key});

  static String routeName = 'onboard2';
  static String routePath = '/onboard2';

  @override
  State<Onboard2Widget> createState() => _Onboard2WidgetState();
}

class _Onboard2WidgetState extends State<Onboard2Widget> {
  late Onboard2Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => Onboard2Model());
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
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Spacer(flex: 2),
              Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/rasa-holic-jsc72f/assets/ob5xlct58vr9/LOGO-rasaholic.png',
                    width: 275.0,
                    height: 300.0,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Spacer(),
              FFButtonWidget(
                onPressed: () async {
                  context.pushNamed(LoginWidget.routeName);
                },
                text: 'LogIn',
                options: FFButtonOptions(
                  width: 317.0,
                  height: 50.0,
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: Color(0xFFF05A3C),
                  textStyle: FlutterFlowTheme.of(context).bodyLarge.override(
                        font: GoogleFonts.inter(
                          fontWeight: FontWeight.bold,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                        ),
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        fontSize: 24.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.bold,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyLarge.fontStyle,
                      ),
                  elevation: 0.0,
                  borderRadius: BorderRadius.circular(16.0),
                  hoverColor: FlutterFlowTheme.of(context).secondaryBackground,
                  hoverBorderSide: BorderSide(
                    color: Color(0xFFF05A3C),
                  ),
                  hoverTextColor: Color(0xFFF05A3C),
                ),
              ),
              Spacer(),
              FFButtonWidget(
                onPressed: () async {
                  context.pushNamed(CreateAccountWidget.routeName);
                },
                text: 'Create Account',
                options: FFButtonOptions(
                  width: 317.0,
                  height: 50.0,
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: Color(0xFFF05A3C),
                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                        font: GoogleFonts.interTight(
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                        color: Colors.white,
                        fontSize: 24.0,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).titleSmall.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleSmall.fontStyle,
                      ),
                  elevation: 0.0,
                  borderRadius: BorderRadius.circular(16.0),
                  hoverColor: FlutterFlowTheme.of(context).secondary,
                  hoverBorderSide: BorderSide(
                    color: FlutterFlowTheme.of(context).primary,
                  ),
                  hoverTextColor: FlutterFlowTheme.of(context).primary,
                ),
              ),
              Spacer(flex: 4),
            ],
          ),
        ),
      ),
    );
  }
}
