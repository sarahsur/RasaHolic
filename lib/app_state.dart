import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _statusTab = 'Personal';
  String get statusTab => _statusTab;
  set statusTab(String value) {
    _statusTab = value;
  }

  List<DocumentReference> _checkedItems = [];
  List<DocumentReference> get checkedItems => _checkedItems;
  set checkedItems(List<DocumentReference> value) {
    _checkedItems = value;
  }

  void addToCheckedItems(DocumentReference value) {
    checkedItems.add(value);
  }

  void removeFromCheckedItems(DocumentReference value) {
    checkedItems.remove(value);
  }

  void removeAtIndexFromCheckedItems(int index) {
    checkedItems.removeAt(index);
  }

  void updateCheckedItemsAtIndex(
    int index,
    DocumentReference Function(DocumentReference) updateFn,
  ) {
    checkedItems[index] = updateFn(_checkedItems[index]);
  }

  void insertAtIndexInCheckedItems(int index, DocumentReference value) {
    checkedItems.insert(index, value);
  }

  List<String> _namaTerpilih = [];
  List<String> get namaTerpilih => _namaTerpilih;
  set namaTerpilih(List<String> value) {
    _namaTerpilih = value;
  }

  void addToNamaTerpilih(String value) {
    namaTerpilih.add(value);
  }

  void removeFromNamaTerpilih(String value) {
    namaTerpilih.remove(value);
  }

  void removeAtIndexFromNamaTerpilih(int index) {
    namaTerpilih.removeAt(index);
  }

  void updateNamaTerpilihAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    namaTerpilih[index] = updateFn(_namaTerpilih[index]);
  }

  void insertAtIndexInNamaTerpilih(int index, String value) {
    namaTerpilih.insert(index, value);
  }
}
