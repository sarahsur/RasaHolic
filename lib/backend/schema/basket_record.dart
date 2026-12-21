import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BasketRecord extends FirestoreRecord {
  BasketRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "p_nama" field.
  String? _pNama;
  String get pNama => _pNama ?? '';
  bool hasPNama() => _pNama != null;

  // "p_harga" field.
  int? _pHarga;
  int get pHarga => _pHarga ?? 0;
  bool hasPHarga() => _pHarga != null;

  // "p_toko" field.
  String? _pToko;
  String get pToko => _pToko ?? '';
  bool hasPToko() => _pToko != null;

  // "p_userRef" field.
  DocumentReference? _pUserRef;
  DocumentReference? get pUserRef => _pUserRef;
  bool hasPUserRef() => _pUserRef != null;

  // "p_jumlah" field.
  int? _pJumlah;
  int get pJumlah => _pJumlah ?? 0;
  bool hasPJumlah() => _pJumlah != null;

  // "p_tokoRef" field.
  DocumentReference? _pTokoRef;
  DocumentReference? get pTokoRef => _pTokoRef;
  bool hasPTokoRef() => _pTokoRef != null;

  // "p_foto" field.
  String? _pFoto;
  String get pFoto => _pFoto ?? '';
  bool hasPFoto() => _pFoto != null;

  void _initializeFields() {
    _pNama = snapshotData['p_nama'] as String?;
    _pHarga = castToType<int>(snapshotData['p_harga']);
    _pToko = snapshotData['p_toko'] as String?;
    _pUserRef = snapshotData['p_userRef'] as DocumentReference?;
    _pJumlah = castToType<int>(snapshotData['p_jumlah']);
    _pTokoRef = snapshotData['p_tokoRef'] as DocumentReference?;
    _pFoto = snapshotData['p_foto'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('basket');

  static Stream<BasketRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BasketRecord.fromSnapshot(s));

  static Future<BasketRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BasketRecord.fromSnapshot(s));

  static BasketRecord fromSnapshot(DocumentSnapshot snapshot) => BasketRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BasketRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BasketRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BasketRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BasketRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createBasketRecordData({
  String? pNama,
  int? pHarga,
  String? pToko,
  DocumentReference? pUserRef,
  int? pJumlah,
  DocumentReference? pTokoRef,
  String? pFoto,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'p_nama': pNama,
      'p_harga': pHarga,
      'p_toko': pToko,
      'p_userRef': pUserRef,
      'p_jumlah': pJumlah,
      'p_tokoRef': pTokoRef,
      'p_foto': pFoto,
    }.withoutNulls,
  );

  return firestoreData;
}

class BasketRecordDocumentEquality implements Equality<BasketRecord> {
  const BasketRecordDocumentEquality();

  @override
  bool equals(BasketRecord? e1, BasketRecord? e2) {
    return e1?.pNama == e2?.pNama &&
        e1?.pHarga == e2?.pHarga &&
        e1?.pToko == e2?.pToko &&
        e1?.pUserRef == e2?.pUserRef &&
        e1?.pJumlah == e2?.pJumlah &&
        e1?.pTokoRef == e2?.pTokoRef &&
        e1?.pFoto == e2?.pFoto;
  }

  @override
  int hash(BasketRecord? e) => const ListEquality().hash([
        e?.pNama,
        e?.pHarga,
        e?.pToko,
        e?.pUserRef,
        e?.pJumlah,
        e?.pTokoRef,
        e?.pFoto
      ]);

  @override
  bool isValidKey(Object? o) => o is BasketRecord;
}
