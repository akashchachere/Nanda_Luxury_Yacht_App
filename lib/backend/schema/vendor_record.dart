import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/util/firestore_util.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VendorRecord extends FirestoreRecord {
  VendorRecord._(DocumentReference reference, Map<String, dynamic> data) : super(reference, data) {}
  String get badd => snapshotData['badd'] as String? ?? '';
  String get bname => snapshotData['bname'] as String? ?? '';
  String get lisna => snapshotData['lisna'] as String? ?? '';
  String get ofname => snapshotData['ofname'] as String? ?? '';
  String get olname => snapshotData['olname'] as String? ?? '';
  String get phone => snapshotData['phone'] as String? ?? '';
  String get role => snapshotData['role'] as String? ?? '';
  static CollectionReference get collection => FirebaseFirestore.instance.collection('vendor');
  static VendorRecord fromSnapshot(DocumentSnapshot snapshot) => VendorRecord._(snapshot.reference, mapFromFirestore(snapshot.data() as Map<String, dynamic>));
}
Map<String, dynamic> createVendorRecordData({String? badd, String? bname, String? lisna, String? ofname, String? olname, String? phone}) => mapToFirestore(<String,dynamic>{'badd':badd,'bname':bname,'lisna':lisna,'ofname':ofname,'olname':olname,'phone':phone}.withoutNulls);
