import '/backend/backend.dart';
import '/components/product_view_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'search_grid_widget.dart' show SearchGridWidget;
import 'package:flutter/material.dart';

class SearchGridModel extends FlutterFlowModel<SearchGridWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  List<ProductRecord> simpleSearchResults = [];
  // Models for productView dynamic component.
  late FlutterFlowDynamicModels<ProductViewModel> productViewModels;

  @override
  void initState(BuildContext context) {
    productViewModels = FlutterFlowDynamicModels(() => ProductViewModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    productViewModels.dispose();
  }
}
