import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'backend/schema/structs/index.dart';

class FFAppState extends ChangeNotifier {
  static final FFAppState _instance = FFAppState._internal();
  factory FFAppState() => _instance;
  FFAppState._internal();

  int _navIndex = 0;
  int get navIndex => _navIndex;
  set navIndex(int value) { _navIndex = value; notifyListeners(); }
  bool _isRinging = false;
  bool get isRinging => _isRinging;
  set isRinging(bool value) { _isRinging = value; notifyListeners(); }
  DocumentReference? _activeBookingRef;
  DocumentReference? get activeBookingRef => _activeBookingRef;
  set activeBookingRef(DocumentReference? value) { _activeBookingRef = value; notifyListeners(); }
  String _userRole = '';
  String get userRole => _userRole;
  set userRole(String value) { _userRole = value; notifyListeners(); }
  String _tempRouteName = '';
  String get tempRouteName => _tempRouteName;
  set tempRouteName(String value) { _tempRouteName = value; notifyListeners(); }
  double _tempRoutePrice = 0;
  double get tempRoutePrice => _tempRoutePrice;
  set tempRoutePrice(double value) { _tempRoutePrice = value; notifyListeners(); }
  final List<RoutePriceStruct> _selectedRoute = [];
  List<RoutePriceStruct> get selectedRoute => _selectedRoute;
  final List<String> _routeNames = [];
  List<String> get routeNames => _routeNames;
  void addToSelectedRoute(RoutePriceStruct value) { _selectedRoute.add(value); notifyListeners(); }
  void addToRouteNames(String value) { _routeNames.add(value); notifyListeners(); }
}
