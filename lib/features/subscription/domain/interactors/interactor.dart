import 'package:injectable/injectable.dart';
import 'package:test_app/features/index.dart';

abstract class SubscriptionInteractor {
  Future<bool> addSubscription(DateTime expiryDate);
  Future<DateTime?> getSubscription();
  Future<bool> cancelSubscription();
}

@LazySingleton(as: SubscriptionInteractor)
class SubscriptionInteractorImpl implements SubscriptionInteractor {
  final AddSubscriptionUseCase _addSubscriptionUseCase;
  final GetSubscriptionUseCase _getSubscriptionUseCase;
  final CancelSubscription _cancelSubscriptionUseCase;

  SubscriptionInteractorImpl(this._addSubscriptionUseCase, this._getSubscriptionUseCase, this._cancelSubscriptionUseCase);

  @override
  Future<bool> addSubscription(DateTime expiryDate) {
    return _addSubscriptionUseCase(expiryDate);
  }

  @override
  Future<DateTime?> getSubscription() {
    return _getSubscriptionUseCase();
  }

  @override
  Future<bool> cancelSubscription() {
    return _cancelSubscriptionUseCase();
  }
}
