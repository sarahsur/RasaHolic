import '/components/navbar_bizzo_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'profile_bisnis_widget.dart' show ProfileBisnisWidget;
import 'package:flutter/material.dart';

class ProfileBisnisModel extends FlutterFlowModel<ProfileBisnisWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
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
