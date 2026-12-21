import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MarketRecord extends FirestoreRecord {
  MarketRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "lokasi" field.
  String? _lokasi;
  String get lokasi => _lokasi ?? '';
  bool hasLokasi() => _lokasi != null;

  // "rating_toko" field.
  double? _ratingToko;
  double get ratingToko => _ratingToko ?? 0.0;
  bool hasRatingToko() => _ratingToko != null;

  // "nama_toko" field.
  String? _namaToko;
  String get namaToko => _namaToko ?? '';
  bool hasNamaToko() => _namaToko != null;

  void _initializeFields() {
    _lokasi = snapshotData['lokasi'] as String?;
    _ratingToko = castToType<double>(snapshotData['rating_toko']);
    _namaToko = snapshotData['nama_toko'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('market');

  static Stream<MarketRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MarketRecord.fromSnapshot(s));

  static Future<MarketRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MarketRecord.fromSnapshot(s));

  static MarketRecord fromSnapshot(DocumentSnapshot snapshot) => MarketRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MarketRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MarketRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MarketRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MarketRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createMarketRecordData({
  String? lokasi,
  double? ratingToko,
  String? namaToko,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'lokasi': lokasi,
      'rating_toko': ratingToko,
      'nama_toko': namaToko,
    }.withoutNulls,
  );

  return firestoreData;
}

class MarketRecordDocumentEquality implements Equality<MarketRecord> {
  const MarketRecordDocumentEquality();

  @override
  bool equals(MarketRecord? e1, MarketRecord? e2) {
    return e1?.lokasi == e2?.lokasi &&
        e1?.ratingToko == e2?.ratingToko &&
        e1?.namaToko == e2?.namaToko;
  }

  @override
  int hash(MarketRecord? e) =>
      const ListEquality().hash([e?.lokasi, e?.ratingToko, e?.namaToko]);

  @override
  bool isValidKey(Object? o) => o is MarketRecord;
}
