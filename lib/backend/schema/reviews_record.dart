import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ReviewsRecord extends FirestoreRecord {
  ReviewsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nama_toko" field.
  String? _namaToko;
  String get namaToko => _namaToko ?? '';
  bool hasNamaToko() => _namaToko != null;

  // "rating" field.
  double? _rating;
  double get rating => _rating ?? 0.0;
  bool hasRating() => _rating != null;

  // "ulasan_teks" field.
  String? _ulasanTeks;
  String get ulasanTeks => _ulasanTeks ?? '';
  bool hasUlasanTeks() => _ulasanTeks != null;

  // "pembeliRef" field.
  DocumentReference? _pembeliRef;
  DocumentReference? get pembeliRef => _pembeliRef;
  bool hasPembeliRef() => _pembeliRef != null;

  // "waktu" field.
  DateTime? _waktu;
  DateTime? get waktu => _waktu;
  bool hasWaktu() => _waktu != null;

  void _initializeFields() {
    _namaToko = snapshotData['nama_toko'] as String?;
    _rating = castToType<double>(snapshotData['rating']);
    _ulasanTeks = snapshotData['ulasan_teks'] as String?;
    _pembeliRef = snapshotData['pembeliRef'] as DocumentReference?;
    _waktu = snapshotData['waktu'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('reviews');

  static Stream<ReviewsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ReviewsRecord.fromSnapshot(s));

  static Future<ReviewsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ReviewsRecord.fromSnapshot(s));

  static ReviewsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReviewsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ReviewsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReviewsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReviewsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ReviewsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createReviewsRecordData({
  String? namaToko,
  double? rating,
  String? ulasanTeks,
  DocumentReference? pembeliRef,
  DateTime? waktu,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nama_toko': namaToko,
      'rating': rating,
      'ulasan_teks': ulasanTeks,
      'pembeliRef': pembeliRef,
      'waktu': waktu,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReviewsRecordDocumentEquality implements Equality<ReviewsRecord> {
  const ReviewsRecordDocumentEquality();

  @override
  bool equals(ReviewsRecord? e1, ReviewsRecord? e2) {
    return e1?.namaToko == e2?.namaToko &&
        e1?.rating == e2?.rating &&
        e1?.ulasanTeks == e2?.ulasanTeks &&
        e1?.pembeliRef == e2?.pembeliRef &&
        e1?.waktu == e2?.waktu;
  }

  @override
  int hash(ReviewsRecord? e) => const ListEquality()
      .hash([e?.namaToko, e?.rating, e?.ulasanTeks, e?.pembeliRef, e?.waktu]);

  @override
  bool isValidKey(Object? o) => o is ReviewsRecord;
}
