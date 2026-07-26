import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GrahRecord extends FirestoreRecord {
  GrahRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "gemail" field.
  String? _gemail;
  String get gemail => _gemail ?? '';
  bool hasGemail() => _gemail != null;

  // "gfname" field.
  String? _gfname;
  String get gfname => _gfname ?? '';
  String get firstName => _gfname ?? '';
  String get role => snapshotData['role'] as String? ?? '';
  bool get bankdetailsadded => snapshotData['bankdetailsadded'] as bool? ?? false;
  bool hasGfname() => _gfname != null;

  // "glname" field.
  String? _glname;
  String get glname => _glname ?? '';
  bool hasGlname() => _glname != null;

  // "gpass" field.
  String? _gpass;
  String get gpass => _gpass ?? '';
  bool hasGpass() => _gpass != null;

  // "gphone" field.
  String? _gphone;
  String get gphone => _gphone ?? '';
  bool hasGphone() => _gphone != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  void _initializeFields() {
    _gemail = snapshotData['gemail'] as String?;
    _gfname = snapshotData['gfname'] as String?;
    _glname = snapshotData['glname'] as String?;
    _gpass = snapshotData['gpass'] as String?;
    _gphone = snapshotData['gphone'] as String?;
    _email = snapshotData['email'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _uid = snapshotData['uid'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _photoUrl = snapshotData['photo_url'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('grah');

  static Stream<GrahRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => GrahRecord.fromSnapshot(s));

  static Future<GrahRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => GrahRecord.fromSnapshot(s));

  static GrahRecord fromSnapshot(DocumentSnapshot snapshot) => GrahRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static GrahRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      GrahRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'GrahRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is GrahRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createGrahRecordData({
  String? gemail,
  String? gfname,
  String? glname,
  String? gpass,
  String? gphone,
  String? email,
  String? phoneNumber,
  String? uid,
  String? displayName,
  DateTime? createdTime,
  String? photoUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'gemail': gemail,
      'gfname': gfname,
      'glname': glname,
      'gpass': gpass,
      'gphone': gphone,
      'email': email,
      'phone_number': phoneNumber,
      'uid': uid,
      'display_name': displayName,
      'created_time': createdTime,
      'photo_url': photoUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class GrahRecordDocumentEquality implements Equality<GrahRecord> {
  const GrahRecordDocumentEquality();

  @override
  bool equals(GrahRecord? e1, GrahRecord? e2) {
    return e1?.gemail == e2?.gemail &&
        e1?.gfname == e2?.gfname &&
        e1?.glname == e2?.glname &&
        e1?.gpass == e2?.gpass &&
        e1?.gphone == e2?.gphone &&
        e1?.email == e2?.email &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.uid == e2?.uid &&
        e1?.displayName == e2?.displayName &&
        e1?.createdTime == e2?.createdTime &&
        e1?.photoUrl == e2?.photoUrl;
  }

  @override
  int hash(GrahRecord? e) => const ListEquality().hash([
        e?.gemail,
        e?.gfname,
        e?.glname,
        e?.gpass,
        e?.gphone,
        e?.email,
        e?.phoneNumber,
        e?.uid,
        e?.displayName,
        e?.createdTime,
        e?.photoUrl
      ]);

  @override
  bool isValidKey(Object? o) => o is GrahRecord;
}
