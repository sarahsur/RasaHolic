import '/flutter_flow/flutter_flow_util.dart';
import 'room_chat_widget.dart' show RoomChatWidget;
import 'package:flutter/material.dart';

class RoomChatModel extends FlutterFlowModel<RoomChatWidget> {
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
