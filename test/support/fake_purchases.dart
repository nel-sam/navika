import 'package:nrs_flutter_lib/pro/n_paywall_result.dart';
import 'package:nrs_flutter_lib/pro/n_purchases.dart';

/// A store that answers at once: [entitlements] are active, and the paywall
/// is only counted.
class FakePurchases implements NPurchases {
  FakePurchases([this.entitlements = const {}]);

  final Set<String> entitlements;
  int paywalls = 0;

  @override
  Future<void> configure(String apiKey) async {}

  @override
  Future<void> logIn(String userId) async {}

  @override
  Future<void> logOut() async {}

  @override
  Future<Set<String>> activeEntitlements() async => entitlements;

  @override
  void listen(void Function(Set<String>) onChange) => onChange(entitlements);

  @override
  Future<NPaywallResult> presentPaywall(String entitlement) async {
    paywalls++;
    return NPaywallResult.closed;
  }
}
