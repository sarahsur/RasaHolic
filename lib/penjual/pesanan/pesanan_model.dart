import '/components/navbar_bizzo_widget.dart';
import '/components/pesanan_view_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'pesanan_widget.dart' show PesananWidget;
import 'package:flutter/material.dart';

class PesananModel extends FlutterFlowModel<PesananWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // Model for pesananView component.
  late PesananViewModel pesananViewModel1;
  // Model for pesananView component.
  late PesananViewModel pesananViewModel2;
  // Model for pesananView component.
  late PesananViewModel pesananViewModel3;
  // Model for pesananView component.
  late PesananViewModel pesananViewModel4;
  // Model for navbar_bizzo component.
  late NavbarBizzoModel navbarBizzoModel;

  @override
  void initState(BuildContext context) {
    pesananViewModel1 = createModel(context, () => PesananViewModel());
    pesananViewModel2 = createModel(context, () => PesananViewModel());
    pesananViewModel3 = createModel(context, () => PesananViewModel());
    pesananViewModel4 = createModel(context, () => PesananViewModel());
    navbarBizzoModel = createModel(context, () => NavbarBizzoModel());
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    pesananViewModel1.dispose();
    pesananViewModel2.dispose();
    pesananViewModel3.dispose();
    pesananViewModel4.dispose();
    navbarBizzoModel.dispose();
  }
}
