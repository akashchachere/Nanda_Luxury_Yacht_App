import 'dart:async';
import 'package:collection/collection.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/util/firestore_util.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BookRecord extends FirestoreRecord {
  BookRecord._(DocumentReference reference, Map<String, dynamic> data) : super(reference, data) { _initializeFields(); }
  String get fullname => snapshotData['fullname'] as String? ?? '';
  String get uemail => snapshotData['uemail'] as String? ?? '';
  String get uphone => snapshotData['uphone'] as String? ?? '';
  int get nog => castToType<int>(snapshotData['nog']) ?? 0;
  String get splreq => snapshotData['splreq'] as String? ?? '';
  String get vendorid => snapshotData['vendorid'] as String? ?? '';
  String get usid => snapshotData['usid'] as String? ?? '';
  String get status => snapshotData['status'] as String? ?? '';
  DocumentReference? get yachtref => snapshotData['yachtref'] as DocumentReference?;
  DateTime? get cin => snapshotData['cin'] as DateTime?;
  DateTime? get chkinDate => snapshotData['chkinDate'] as DateTime?;
  DateTime? get chkoutDate => snapshotData['chkoutDate'] as DateTime?;
  int get nod => castToType<int>(snapshotData['nod']) ?? 0;
  String get bookedyacht => snapshotData['bookedyacht'] as String? ?? '';
  String get bpick => snapshotData['bpick'] as String? ?? '';
  String get bcomp => snapshotData['bcomp'] as String? ?? '';
  String get broute => snapshotData['broute'] as String? ?? '';
  double get vendorearning => (snapshotData['vendorearning'] as num?)?.toDouble() ?? 0;
  double get adminearn => (snapshotData['adminearn'] as num?)?.toDouble() ?? 0;
  String get usrou => snapshotData['usrou'] as String? ?? '';
  bool get isamountpaid => snapshotData['isamountpaid'] as bool? ?? false;
  DocumentReference? get vendorRef => snapshotData['vendorRef'] as DocumentReference?;
  String get selRout => snapshotData['selRout'] as String? ?? '';
  String get bcname => snapshotData['bcname'] as String? ?? '';
  int get bcnum => castToType<int>(snapshotData['bcnum']) ?? 0;
  double get bprice => (snapshotData['bprice'] as num?)?.toDouble() ?? 0;
  DocumentReference? get useref => snapshotData['useref'] as DocumentReference?;
  void _initializeFields() {}
  static CollectionReference get collection => FirebaseFirestore.instance.collection('book');
  static Stream<BookRecord> getDocument(DocumentReference ref) => ref.snapshots().map((s) => fromSnapshot(s));
  static Future<BookRecord> getDocumentOnce(DocumentReference ref) => ref.get().then(fromSnapshot);
  static BookRecord fromSnapshot(DocumentSnapshot snapshot) => BookRecord._(snapshot.reference, mapFromFirestore(snapshot.data() as Map<String, dynamic>));
  static BookRecord getDocumentFromData(Map<String, dynamic> data, DocumentReference reference) => BookRecord._(reference, mapFromFirestore(data));
}

Map<String, dynamic> createBookRecordData({String? fullname, String? uemail, String? uphone, int? nog, String? splreq, String? vendorid, String? usid, String? status, DocumentReference? yachtref, DateTime? cin, DateTime? chkinDate, DateTime? chkoutDate, int? nod, String? bookedyacht, String? bpick, String? bcomp, String? broute, double? vendorearning, double? adminearn, String? usrou, bool? isamountpaid, DocumentReference? vendorRef, String? selRout, String? bcname, int? bcnum, double? bprice, DocumentReference? useref}) => mapToFirestore(<String, dynamic>{'fullname': fullname, 'uemail': uemail, 'uphone': uphone, 'nog': nog, 'splreq': splreq, 'vendorid': vendorid, 'usid': usid, 'status': status, 'yachtref': yachtref, 'cin': cin, 'chkinDate': chkinDate, 'chkoutDate': chkoutDate, 'nod': nod, 'bookedyacht': bookedyacht, 'bpick': bpick, 'bcomp': bcomp, 'broute': broute, 'vendorearning': vendorearning, 'adminearn': adminearn, 'usrou': usrou, 'isamountpaid': isamountpaid, 'vendorRef': vendorRef, 'selRout': selRout, 'bcname': bcname, 'bcnum': bcnum, 'bprice': bprice, 'useref': useref}.withoutNulls);

class BookRecordDocumentEquality implements Equality<BookRecord> { const BookRecordDocumentEquality(); @override bool equals(BookRecord? a, BookRecord? b) => a?.reference.path == b?.reference.path && a?.snapshotData == b?.snapshotData; @override int hash(BookRecord? value) => value?.reference.path.hashCode ?? 0; @override bool isValidKey(Object? o) => o is BookRecord; }
