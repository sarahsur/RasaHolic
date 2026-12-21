import '/components/navbar_bizzo_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'homepage_bisnis_widget.dart' show HomepageBisnisWidget;
import 'package:flutter/material.dart';

class HomepageBisnisModel extends FlutterFlowModel<HomepageBisnisWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for navbar_bizzo component.
  late NavbarBizzoModel navbarBizzoModel;

  @override
  void initState(BuildContext context) {
    navbarBizzoModel = createModel(context, () => NavbarBizzoModel());
  }

  @override
  void dispose() {
    navbarBizzoModel.dispose();
  }
}
