import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class SubscriptionSharedService {
  Future<bool> addSubscriptionExpiryDate(DateTime expiryDate);

  Future<DateTime?> getSubscriptionExpiryDate();

  Future<bool> cancelSubscription();
}

@LazySingleton(as: SubscriptionSharedService)
class SubscriptionSharedServiceImpl implements SubscriptionSharedService {
  final SharedPreferences _sharedPreferences;
  static const String _subscriptionExpiryDateKey = 'subscription_expiry_date';

  SubscriptionSharedServiceImpl(this._sharedPreferences);

  @override
  Future<bool> addSubscriptionExpiryDate(DateTime expiryDate) async {
    return await _sharedPreferences.setString(_subscriptionExpiryDateKey, expiryDate.toIso8601String());
  }

  @override
  Future<DateTime?> getSubscriptionExpiryDate() async {
    final expiryDateString = _sharedPreferences.getString(_subscriptionExpiryDateKey);
    if (expiryDateString != null) {
      return DateTime.tryParse(expiryDateString);
    }
    return null;
  }

  @override
  Future<bool> cancelSubscription() async {
    return await _sharedPreferences.remove(_subscriptionExpiryDateKey);
  }
}
