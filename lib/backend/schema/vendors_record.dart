import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VendorsRecord extends FirestoreRecord {
  VendorsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "businessAddress" field.
  String? _businessAddress;
  String get businessAddress => _businessAddress ?? '';
  bool hasBusinessAddress() => _businessAddress != null;

  // "businessName" field.
  String? _businessName;
  String get businessName => _businessName ?? '';
  bool hasBusinessName() => _businessName != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "licenseNumber" field.
  String? _licenseNumber;
  String get licenseNumber => _licenseNumber ?? '';
  bool hasLicenseNumber() => _licenseNumber != null;

  // "yachtsCount" field.
  int? _yachtsCount;
  int get yachtsCount => _yachtsCount ?? 0;
  bool hasYachtsCount() => _yachtsCount != null;

  // "ownerEmail" field.
  String? _ownerEmail;
  String get ownerEmail => _ownerEmail ?? '';
  bool hasOwnerEmail() => _ownerEmail != null;

  // "ownerLast" field.
  String? _ownerLast;
  String get ownerLast => _ownerLast ?? '';
  bool hasOwnerLast() => _ownerLast != null;

  // "ownerName" field.
  String? _ownerName;
  String get ownerName => _ownerName ?? '';
  bool hasOwnerName() => _ownerName != null;

  // "ownerPass" field.
  String? _ownerPass;
  String get ownerPass => _ownerPass ?? '';
  bool hasOwnerPass() => _ownerPass != null;

  // "ownerPhone" field.
  int? _ownerPhone;
  int get ownerPhone => _ownerPhone ?? 0;
  bool hasOwnerPhone() => _ownerPhone != null;

  void _initializeFields() {
    _businessAddress = snapshotData['businessAddress'] as String?;
    _businessName = snapshotData['businessName'] as String?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _licenseNumber = snapshotData['licenseNumber'] as String?;
    _yachtsCount = castToType<int>(snapshotData['yachtsCount']);
    _ownerEmail = snapshotData['ownerEmail'] as String?;
    _ownerLast = snapshotData['ownerLast'] as String?;
    _ownerName = snapshotData['ownerName'] as String?;
    _ownerPass = snapshotData['ownerPass'] as String?;
    _ownerPhone = castToType<int>(snapshotData['ownerPhone']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('vendors');

  static Stream<VendorsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VendorsRecord.fromSnapshot(s));

  static Future<VendorsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VendorsRecord.fromSnapshot(s));

  static VendorsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      VendorsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VendorsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VendorsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VendorsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VendorsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVendorsRecordData({
  String? businessAddress,
  String? businessName,
  DateTime? createdAt,
  String? licenseNumber,
  int? yachtsCount,
  String? ownerEmail,
  String? ownerLast,
  String? ownerName,
  String? ownerPass,
  int? ownerPhone,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'businessAddress': businessAddress,
      'businessName': businessName,
      'createdAt': createdAt,
      'licenseNumber': licenseNumber,
      'yachtsCount': yachtsCount,
      'ownerEmail': ownerEmail,
      'ownerLast': ownerLast,
      'ownerName': ownerName,
      'ownerPass': ownerPass,
      'ownerPhone': ownerPhone,
    }.withoutNulls,
  );

  return firestoreData;
}

class VendorsRecordDocumentEquality implements Equality<VendorsRecord> {
  const VendorsRecordDocumentEquality();

  @override
  bool equals(VendorsRecord? e1, VendorsRecord? e2) {
    return e1?.businessAddress == e2?.businessAddress &&
        e1?.businessName == e2?.businessName &&
        e1?.createdAt == e2?.createdAt &&
        e1?.licenseNumber == e2?.licenseNumber &&
        e1?.yachtsCount == e2?.yachtsCount &&
        e1?.ownerEmail == e2?.ownerEmail &&
        e1?.ownerLast == e2?.ownerLast &&
        e1?.ownerName == e2?.ownerName &&
        e1?.ownerPass == e2?.ownerPass &&
        e1?.ownerPhone == e2?.ownerPhone;
  }

  @override
  int hash(VendorsRecord? e) => const ListEquality().hash([
        e?.businessAddress,
        e?.businessName,
        e?.createdAt,
        e?.licenseNumber,
        e?.yachtsCount,
        e?.ownerEmail,
        e?.ownerLast,
        e?.ownerName,
        e?.ownerPass,
        e?.ownerPhone
      ]);

  @override
  bool isValidKey(Object? o) => o is VendorsRecord;
}
