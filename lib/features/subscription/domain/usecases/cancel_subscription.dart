import 'package:injectable/injectable.dart';
import 'package:test_app/features/index.dart';

@injectable
class CancelSubscription {
  final SubscriptionSharedService _sharedService;

  CancelSubscription(this._sharedService);

  Future<bool> call() async {
    return await _sharedService.cancelSubscription();
  }
}
