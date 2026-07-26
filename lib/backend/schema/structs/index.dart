import 'package:cloud_firestore/cloud_firestore.dart';

class RoutePriceStruct {
  RoutePriceStruct({this.route, double? price}) : _price = price;
  String? route;
  double? _price;
  double get price => _price ?? 0;
  Map<String, dynamic> toMap() => {'route': route, 'price': _price};
  static RoutePriceStruct fromMap(Map<String, dynamic> data) => RoutePriceStruct(
        route: data['route'] as String?,
        price: (data['price'] as num?)?.toDouble(),
      );
}

List<Map<String, dynamic>> getRoutePriceListFirestoreData(List<RoutePriceStruct> values) =>
    values.map((value) => value.toMap()).toList();

List<RoutePriceStruct> getRoutePriceListFromFirestore(dynamic value) => (value as List? ?? const [])
    .whereType<Map>()
    .map((item) => RoutePriceStruct.fromMap(Map<String, dynamic>.from(item)))
    .toList();
