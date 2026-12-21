import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TransaksiRecord extends FirestoreRecord {
  TransaksiRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "order_id" field.
  String? _orderId;
  String get orderId => _orderId ?? '';
  bool hasOrderId() => _orderId != null;

  // "pembeli_ref" field.
  DocumentReference? _pembeliRef;
  DocumentReference? get pembeliRef => _pembeliRef;
  bool hasPembeliRef() => _pembeliRef != null;

  // "total_harga" field.
  double? _totalHarga;
  double get totalHarga => _totalHarga ?? 0.0;
  bool hasTotalHarga() => _totalHarga != null;

  // "metode_pembayaran" field.
  String? _metodePembayaran;
  String get metodePembayaran => _metodePembayaran ?? '';
  bool hasMetodePembayaran() => _metodePembayaran != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "waktu_pesan" field.
  DateTime? _waktuPesan;
  DateTime? get waktuPesan => _waktuPesan;
  bool hasWaktuPesan() => _waktuPesan != null;

  // "toko_nama" field.
  String? _tokoNama;
  String get tokoNama => _tokoNama ?? '';
  bool hasTokoNama() => _tokoNama != null;

  // "item_list" field.
  List<DocumentReference>? _itemList;
  List<DocumentReference> get itemList => _itemList ?? const [];
  bool hasItemList() => _itemList != null;

  void _initializeFields() {
    _orderId = snapshotData['order_id'] as String?;
    _pembeliRef = snapshotData['pembeli_ref'] as DocumentReference?;
    _totalHarga = castToType<double>(snapshotData['total_harga']);
    _metodePembayaran = snapshotData['metode_pembayaran'] as String?;
    _status = snapshotData['status'] as String?;
    _waktuPesan = snapshotData['waktu_pesan'] as DateTime?;
    _tokoNama = snapshotData['toko_nama'] as String?;
    _itemList = getDataList(snapshotData['item_list']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('transaksi');

  static Stream<TransaksiRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TransaksiRecord.fromSnapshot(s));

  static Future<TransaksiRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TransaksiRecord.fromSnapshot(s));

  static TransaksiRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TransaksiRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TransaksiRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TransaksiRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TransaksiRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TransaksiRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createTransaksiRecordData({
  String? orderId,
  DocumentReference? pembeliRef,
  double? totalHarga,
  String? metodePembayaran,
  String? status,
  DateTime? waktuPesan,
  String? tokoNama,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'order_id': orderId,
      'pembeli_ref': pembeliRef,
      'total_harga': totalHarga,
      'metode_pembayaran': metodePembayaran,
      'status': status,
      'waktu_pesan': waktuPesan,
      'toko_nama': tokoNama,
    }.withoutNulls,
  );

  return firestoreData;
}

class TransaksiRecordDocumentEquality implements Equality<TransaksiRecord> {
  const TransaksiRecordDocumentEquality();

  @override
  bool equals(TransaksiRecord? e1, TransaksiRecord? e2) {
    const listEquality = ListEquality();
    return e1?.orderId == e2?.orderId &&
        e1?.pembeliRef == e2?.pembeliRef &&
        e1?.totalHarga == e2?.totalHarga &&
        e1?.metodePembayaran == e2?.metodePembayaran &&
        e1?.status == e2?.status &&
        e1?.waktuPesan == e2?.waktuPesan &&
        e1?.tokoNama == e2?.tokoNama &&
        listEquality.equals(e1?.itemList, e2?.itemList);
  }

  @override
  int hash(TransaksiRecord? e) => const ListEquality().hash([
        e?.orderId,
        e?.pembeliRef,
        e?.totalHarga,
        e?.metodePembayaran,
        e?.status,
        e?.waktuPesan,
        e?.tokoNama,
        const ListEquality().hash(e?.itemList)
      ]);

  @override
  bool isValidKey(Object? o) => o is TransaksiRecord;
}
