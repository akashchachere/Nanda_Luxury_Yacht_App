import 'dart:async';
import 'package:collection/collection.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/util/firestore_util.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(DocumentReference reference, Map<String, dynamic> data) : super(reference, data) {}
  String get uid => snapshotData['uid'] as String? ?? '';
  String get email => snapshotData['email'] as String? ?? '';
  String get displayName => snapshotData['display_name'] as String? ?? '';
  String get photoUrl => snapshotData['photo_url'] as String? ?? '';
  String get phoneNumber => snapshotData['phone_number'] as String? ?? '';
  String get firstName => snapshotData['first_name'] as String? ?? '';
  String get lastName => snapshotData['last_name'] as String? ?? '';
  String get role => snapshotData['role'] as String? ?? '';
  String get accofven => snapshotData['accofven'] as String? ?? '';
  String get offadd => snapshotData['offadd'] as String? ?? '';
  String get ifscven => snapshotData['ifscven'] as String? ?? '';
  String get canpho => snapshotData['canpho'] as String? ?? '';
  String get acchold => snapshotData['acchold'] as String? ?? '';
  bool get bankdetailsadded => snapshotData['bankdetailsadded'] as bool? ?? false;
  static CollectionReference get collection => FirebaseFirestore.instance.collection('users');
  static Stream<UsersRecord> getDocument(DocumentReference ref) => ref.snapshots().map((s) => fromSnapshot(s));
  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) => ref.get().then(fromSnapshot);
  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(snapshot.reference, mapFromFirestore(snapshot.data() as Map<String, dynamic>));
  static UsersRecord getDocumentFromData(Map<String, dynamic> data, DocumentReference reference) => UsersRecord._(reference, mapFromFirestore(data));
}
Map<String, dynamic> createUsersRecordData({String? uid, String? email, String? displayName, String? photoUrl, String? phoneNumber, String? firstName, String? lastName, String? role, String? accofven, String? offadd, String? ifscven, String? canpho, String? acchold, bool? bankdetailsadded}) => mapToFirestore(<String, dynamic>{'uid': uid, 'email': email, 'display_name': displayName, 'photo_url': photoUrl, 'phone_number': phoneNumber, 'first_name': firstName, 'last_name': lastName, 'role': role, 'accofven': accofven, 'offadd': offadd, 'ifscven': ifscven, 'canpho': canpho, 'acchold': acchold, 'bankdetailsadded': bankdetailsadded}.withoutNulls);
class UsersRecordDocumentEquality implements Equality<UsersRecord> { const UsersRecordDocumentEquality(); @override bool equals(UsersRecord? a, UsersRecord? b) => a?.reference.path == b?.reference.path; @override int hash(UsersRecord? value) => value?.reference.path.hashCode ?? 0; @override bool isValidKey(Object? o) => o is UsersRecord; }
