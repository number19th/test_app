import 'package:injectable/injectable.dart';
import 'package:test_app/features/index.dart';

@injectable
class GetSubscriptionUseCase {
  final SubscriptionSharedService _subscriptionSharedService;

  GetSubscriptionUseCase(this._subscriptionSharedService);
  Future<DateTime?> call() => _subscriptionSharedService.getSubscriptionExpiryDate();
}
