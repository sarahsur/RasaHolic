import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/auth/firebase_auth/auth_util.dart';

List<String> getUniqueMarket(List<BasketRecord> basketDocs) {
  // Mengambil field p_toko dari setiap record, lalu menghapus duplikat
  return basketDocs
      .map((doc) => doc.pToko)
      .where((name) => name != null && name.isNotEmpty)
      .toSet()
      .toList();
}

List<DocumentReference> combineLists(
  List<DocumentReference> current,
  List<BasketRecord> next,
) {
  current.addAll(next.map((e) => e.reference));
  return current.toSet().toList(); // toSet agar tidak ada ID ganda
}

List<DocumentReference> getDocsRefs(List<BasketRecord> docs) {
  return docs.map((e) => e.reference).toList();
}

double? calculateTotal(
  List<BasketRecord> allBasket,
  List<DocumentReference> selectedItems,
) {
  double total = 0;
  for (var doc in allBasket) {
    if (selectedItems.contains(doc.reference)) {
      total += (doc.pHarga ?? 0) * (doc.pJumlah ?? 1);
    }
  }
  return total;
}

bool? isAllMarketItemsChecked(
  List<DocumentReference> marketItems,
  List<DocumentReference> checkedItems,
) {
  if (marketItems.isEmpty) return false;
  // Mengecek apakah SEMUA item di toko tersebut ada di dalam daftar yang dicentang
  return marketItems.every((item) => checkedItems.contains(item));
}
