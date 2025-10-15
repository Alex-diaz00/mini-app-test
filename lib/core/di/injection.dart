import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/datasources/favorites_datasource.dart';
import '../../data/datasources/local_property_datasource.dart';
import '../../data/repositories/property_repository_impl.dart';
import '../../domain/repositories/property_repository.dart';
import '../../domain/usecases/get_properties_usecase.dart';
import '../../domain/usecases/get_properties_count_usecase.dart';
import '../../domain/usecases/get_property_by_id_usecase.dart';
import '../../domain/usecases/toggle_favorite_usecase.dart';
import '../../domain/usecases/get_favorite_properties_usecase.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  getIt.registerLazySingleton<LocalPropertyDataSource>(
    () => LocalPropertyDataSourceImpl(),
  );

  getIt.registerLazySingleton<FavoritesDataSource>(
    () => FavoritesDataSourceImpl(getIt<SharedPreferences>()),
  );

  getIt.registerLazySingleton<PropertyRepository>(
    () => PropertyRepositoryImpl(
      getIt<LocalPropertyDataSource>(),
      getIt<FavoritesDataSource>(),
    ),
  );

  getIt.registerLazySingleton(
    () => GetPropertiesUseCase(getIt<PropertyRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetPropertiesCountUseCase(getIt<PropertyRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetPropertyByIdUseCase(getIt<PropertyRepository>()),
  );
  getIt.registerLazySingleton(
    () => ToggleFavoriteUseCase(getIt<PropertyRepository>()),
  );
  getIt.registerLazySingleton(
    () => GetFavoritePropertiesUseCase(getIt<PropertyRepository>()),
  );
}
