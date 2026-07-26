import 'package:flutter_test/flutter_test.dart';
import 'package:nanda_luxury_yachts/app_state.dart';

void main() {
  test('FFAppState provides safe booking defaults', () {
    final state = FFAppState();

    expect(state.userRole, isEmpty);
    expect(state.activeBookingRef, isNull);
    expect(state.tempRouteName, isEmpty);
    expect(state.tempRoutePrice, 0);
    expect(state.selectedRoute, isEmpty);
    expect(state.routeNames, isEmpty);
  });
}
