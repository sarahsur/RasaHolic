import '/flutter_flow/flutter_flow_util.dart';
import 'room_chat_bisnis_widget.dart' show RoomChatBisnisWidget;
import 'package:flutter/material.dart';

class RoomChatBisnisModel extends FlutterFlowModel<RoomChatBisnisWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
