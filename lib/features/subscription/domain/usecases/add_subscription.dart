import 'package:injectable/injectable.dart';
import 'package:test_app/features/index.dart';

@injectable
class AddSubscriptionUseCase {
  final SubscriptionSharedService _subscriptionSharedService;

  AddSubscriptionUseCase(this._subscriptionSharedService);

  Future<bool> call(DateTime expiryDate) => _subscriptionSharedService.addSubscriptionExpiryDate(expiryDate);
}
