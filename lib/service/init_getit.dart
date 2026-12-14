
import 'package:get_it/get_it.dart';
import 'package:midexams/repository/meals_repo.dart';
import 'package:midexams/service/api_service.dart';
import 'package:midexams/service/navigation_service.dart';

final GetIt getIt = GetIt.instance;
   
      void satUpLocator() {
     getIt.registerLazySingleton<NavigationService>( () => NavigationService());
     getIt.registerLazySingleton<ApiService>( () => ApiService());
     getIt.registerLazySingleton<MealsRepo>(() => MealsRepoImpl(getIt<ApiService>()));
}
