import '/flutter_flow/flutter_flow_util.dart';
import 'create_product_widget.dart' show CreateProductWidget;
import 'package:flutter/material.dart';

class CreateProductModel extends FlutterFlowModel<CreateProductWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for productName widget.
  FocusNode? productNameFocusNode;
  TextEditingController? productNameTextController;
  String? Function(BuildContext, String?)? productNameTextControllerValidator;
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  // State field(s) for price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  // State field(s) for ktgr widget.
  FocusNode? ktgrFocusNode;
  TextEditingController? ktgrTextController;
  String? Function(BuildContext, String?)? ktgrTextControllerValidator;
  // State field(s) for stok widget.
  FocusNode? stokFocusNode;
  TextEditingController? stokTextController;
  String? Function(BuildContext, String?)? stokTextControllerValidator;
  // State field(s) for laku widget.
  FocusNode? lakuFocusNode;
  TextEditingController? lakuTextController;
  String? Function(BuildContext, String?)? lakuTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    productNameFocusNode?.dispose();
    productNameTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    priceFocusNode?.dispose();
    priceTextController?.dispose();

    ktgrFocusNode?.dispose();
    ktgrTextController?.dispose();

    stokFocusNode?.dispose();
    stokTextController?.dispose();

    lakuFocusNode?.dispose();
    lakuTextController?.dispose();
  }
}
