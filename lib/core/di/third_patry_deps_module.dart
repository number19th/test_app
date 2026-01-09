import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class ThirdPartyDepsModule {
  @lazySingleton
  @preResolve
  Future<SharedPreferences> provideSharedPreferences() async => await SharedPreferences.getInstance();
}
