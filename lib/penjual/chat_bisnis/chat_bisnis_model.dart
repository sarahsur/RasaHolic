import '/components/navbar_bizzo_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'chat_bisnis_widget.dart' show ChatBisnisWidget;
import 'package:flutter/material.dart';

class ChatBisnisModel extends FlutterFlowModel<ChatBisnisWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for navbar_bizzo component.
  late NavbarBizzoModel navbarBizzoModel;

  @override
  void initState(BuildContext context) {
    navbarBizzoModel = createModel(context, () => NavbarBizzoModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    navbarBizzoModel.dispose();
  }
}
