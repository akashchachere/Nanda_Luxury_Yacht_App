import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/backend/schema/structs/index.dart';

class YachtsRecord extends FirestoreRecord {
  YachtsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "yname" field.
  String? _yname;
  String get yname => _yname ?? '';
  bool hasYname() => _yname != null;

  // "yprice" field.
  int? _yprice;
  int get yprice => _yprice ?? 0;
  bool hasYprice() => _yprice != null;

  // "ydesc" field.
  String? _ydesc;
  String get ydesc => _ydesc ?? '';
  bool hasYdesc() => _ydesc != null;

  // "ylength" field.
  String? _ylength;
  String get ylength => _ylength ?? '';
  bool hasYlength() => _ylength != null;

  // "ycapacity" field.
  String? _ycapacity;
  String get ycapacity => _ycapacity ?? '';
  bool hasYcapacity() => _ycapacity != null;

  // "yyear" field.
  int? _yyear;
  int get yyear => _yyear ?? 0;
  bool hasYyear() => _yyear != null;

  // "ytype" field.
  List<String>? _ytype;
  List<String> get ytype => _ytype ?? const [];
  bool hasYtype() => _ytype != null;

  // "yamen" field.
  List<String>? _yamen;
  List<String> get yamen => _yamen ?? const [];
  bool hasYamen() => _yamen != null;

  // "ydisc" field.
  int? _ydisc;
  int get ydisc => _ydisc ?? 0;
  bool hasYdisc() => _ydisc != null;

  // "ydtype" field.
  List<String>? _ydtype;
  List<String> get ydtype => _ydtype ?? const [];
  bool hasYdtype() => _ydtype != null;

  // "sdesc" field.
  String? _sdesc;
  String get sdesc => _sdesc ?? '';
  bool hasSdesc() => _sdesc != null;

  // "yimg" field.
  String? _yimg;
  String get yimg => _yimg ?? '';
  bool hasYimg() => _yimg != null;

  List<String> get ok => getDataList(snapshotData['ok']) ?? const [];
  List<RoutePriceStruct> get routess => getRoutePriceListFromFirestore(snapshotData['routess']);
  String get ytime => snapshotData['ytime'] as String? ?? '';
  String get yda => snapshotData['yda'] as String? ?? '';
  int get ycap => castToType<int>(snapshotData['ycap']) ?? 0;
  String get vendorid => snapshotData['vendorid'] as String? ?? '';
  DocumentReference? get vendorRef => snapshotData['vendorRef'] as DocumentReference?;
  String get ypick => snapshotData['ypick'] as String? ?? '';
  String get comp => snapshotData['comp'] as String? ?? '';
  String get yloc => snapshotData['yloc'] as String? ?? '';
  String get cname => snapshotData['cname'] as String? ?? '';
  int get cnum => castToType<int>(snapshotData['cnum']) ?? 0;
  int get perhour => castToType<int>(snapshotData['perhour']) ?? 0;
  bool get isAvailable => snapshotData['isAvailable'] as bool? ?? false;
  double get tempPrice => (snapshotData['tempPrice'] as num?)?.toDouble() ?? 0;

  void _initializeFields() {
    _yname = snapshotData['yname'] as String?;
    _yprice = castToType<int>(snapshotData['yprice']);
    _ydesc = snapshotData['ydesc'] as String?;
    _ylength = snapshotData['ylength'] as String?;
    _ycapacity = snapshotData['ycapacity'] as String?;
    _yyear = castToType<int>(snapshotData['yyear']);
    _ytype = getDataList(snapshotData['ytype']);
    _yamen = getDataList(snapshotData['yamen']);
    _ydisc = castToType<int>(snapshotData['ydisc']);
    _ydtype = getDataList(snapshotData['ydtype']);
    _sdesc = snapshotData['sdesc'] as String?;
    _yimg = snapshotData['yimg'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('yachts');

  static Stream<YachtsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => YachtsRecord.fromSnapshot(s));

  static Future<YachtsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => YachtsRecord.fromSnapshot(s));

  static YachtsRecord fromSnapshot(DocumentSnapshot snapshot) => YachtsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static YachtsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      YachtsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'YachtsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is YachtsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createYachtsRecordData({
  String? yname,
  int? yprice,
  String? ydesc,
  String? ylength,
  String? ycapacity,
  int? yyear,
  int? ydisc,
  String? sdesc,
  String? yimg,
  String? vendorid,
  String? yloc,
  String? ytime,
  String? yda,
  String? cname,
  DocumentReference? vendorRef,
  String? ypick,
  String? comp,
  int? ycap,
  int? perhour,
  int? cnum,
  bool? isAvailable,
  double? tempPrice,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'yname': yname,
      'yprice': yprice,
      'ydesc': ydesc,
      'ylength': ylength,
      'ycapacity': ycapacity,
      'yyear': yyear,
      'ydisc': ydisc,
      'sdesc': sdesc,
      'yimg': yimg,
      'vendorid': vendorid,
      'yloc': yloc,
      'ytime': ytime,
      'yda': yda,
      'cname': cname,
      'vendorRef': vendorRef,
      'ypick': ypick,
      'comp': comp,
      'ycap': ycap,
      'perhour': perhour,
      'cnum': cnum,
      'isAvailable': isAvailable,
      'tempPrice': tempPrice,
    }.withoutNulls,
  );

  return firestoreData;
}

class YachtsRecordDocumentEquality implements Equality<YachtsRecord> {
  const YachtsRecordDocumentEquality();

  @override
  bool equals(YachtsRecord? e1, YachtsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.yname == e2?.yname &&
        e1?.yprice == e2?.yprice &&
        e1?.ydesc == e2?.ydesc &&
        e1?.ylength == e2?.ylength &&
        e1?.ycapacity == e2?.ycapacity &&
        e1?.yyear == e2?.yyear &&
        listEquality.equals(e1?.ytype, e2?.ytype) &&
        listEquality.equals(e1?.yamen, e2?.yamen) &&
        e1?.ydisc == e2?.ydisc &&
        listEquality.equals(e1?.ydtype, e2?.ydtype) &&
        e1?.sdesc == e2?.sdesc &&
        e1?.yimg == e2?.yimg;
  }

  @override
  int hash(YachtsRecord? e) => const ListEquality().hash([
        e?.yname,
        e?.yprice,
        e?.ydesc,
        e?.ylength,
        e?.ycapacity,
        e?.yyear,
        e?.ytype,
        e?.yamen,
        e?.ydisc,
        e?.ydtype,
        e?.sdesc,
        e?.yimg
      ]);

  @override
  bool isValidKey(Object? o) => o is YachtsRecord;
}
