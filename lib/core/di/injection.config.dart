import 'package:get_it/get_it.dart' as getit;
import 'package:injectable/injectable.dart' as inject;

extension GetItInjectableX on getit.GetIt {

  getit.GetIt init({
    String? environment,
    inject.EnvironmentFilter? environmentFilter,
  }) {
    inject.GetItHelper(this, environment, environmentFilter);
    return this;
  }
}
