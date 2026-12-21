import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProductRecord extends FirestoreRecord {
  ProductRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nama_produk" field.
  String? _namaProduk;
  String get namaProduk => _namaProduk ?? '';
  bool hasNamaProduk() => _namaProduk != null;

  // "harga" field.
  int? _harga;
  int get harga => _harga ?? 0;
  bool hasHarga() => _harga != null;

  // "deskripsi" field.
  String? _deskripsi;
  String get deskripsi => _deskripsi ?? '';
  bool hasDeskripsi() => _deskripsi != null;

  // "foto" field.
  String? _foto;
  String get foto => _foto ?? '';
  bool hasFoto() => _foto != null;

  // "stok" field.
  int? _stok;
  int get stok => _stok ?? 0;
  bool hasStok() => _stok != null;

  // "terjual" field.
  int? _terjual;
  int get terjual => _terjual ?? 0;
  bool hasTerjual() => _terjual != null;

  // "rating" field.
  double? _rating;
  double get rating => _rating ?? 0.0;
  bool hasRating() => _rating != null;

  // "kategori" field.
  String? _kategori;
  String get kategori => _kategori ?? '';
  bool hasKategori() => _kategori != null;

  // "nama_toko" field.
  String? _namaToko;
  String get namaToko => _namaToko ?? '';
  bool hasNamaToko() => _namaToko != null;

  // "ref_toko" field.
  DocumentReference? _refToko;
  DocumentReference? get refToko => _refToko;
  bool hasRefToko() => _refToko != null;

  void _initializeFields() {
    _namaProduk = snapshotData['nama_produk'] as String?;
    _harga = castToType<int>(snapshotData['harga']);
    _deskripsi = snapshotData['deskripsi'] as String?;
    _foto = snapshotData['foto'] as String?;
    _stok = castToType<int>(snapshotData['stok']);
    _terjual = castToType<int>(snapshotData['terjual']);
    _rating = castToType<double>(snapshotData['rating']);
    _kategori = snapshotData['kategori'] as String?;
    _namaToko = snapshotData['nama_toko'] as String?;
    _refToko = snapshotData['ref_toko'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('product');

  static Stream<ProductRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProductRecord.fromSnapshot(s));

  static Future<ProductRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProductRecord.fromSnapshot(s));

  static ProductRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProductRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProductRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProductRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProductRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProductRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createProductRecordData({
  String? namaProduk,
  int? harga,
  String? deskripsi,
  String? foto,
  int? stok,
  int? terjual,
  double? rating,
  String? kategori,
  String? namaToko,
  DocumentReference? refToko,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nama_produk': namaProduk,
      'harga': harga,
      'deskripsi': deskripsi,
      'foto': foto,
      'stok': stok,
      'terjual': terjual,
      'rating': rating,
      'kategori': kategori,
      'nama_toko': namaToko,
      'ref_toko': refToko,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProductRecordDocumentEquality implements Equality<ProductRecord> {
  const ProductRecordDocumentEquality();

  @override
  bool equals(ProductRecord? e1, ProductRecord? e2) {
    return e1?.namaProduk == e2?.namaProduk &&
        e1?.harga == e2?.harga &&
        e1?.deskripsi == e2?.deskripsi &&
        e1?.foto == e2?.foto &&
        e1?.stok == e2?.stok &&
        e1?.terjual == e2?.terjual &&
        e1?.rating == e2?.rating &&
        e1?.kategori == e2?.kategori &&
        e1?.namaToko == e2?.namaToko &&
        e1?.refToko == e2?.refToko;
  }

  @override
  int hash(ProductRecord? e) => const ListEquality().hash([
        e?.namaProduk,
        e?.harga,
        e?.deskripsi,
        e?.foto,
        e?.stok,
        e?.terjual,
        e?.rating,
        e?.kategori,
        e?.namaToko,
        e?.refToko
      ]);

  @override
  bool isValidKey(Object? o) => o is ProductRecord;
}
