import 'package:bookapp/Core/utilies/ApiServices.dart';
import 'package:bookapp/feature/Home/Data/Repos/homerepo_impl.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

// ignore: non_constant_identifier_names
void setup_service_locator() {
  getIt.registerSingleton<Apiservices>(
    Apiservices(
      dio: Dio(),
    ),
  );

  getIt.registerSingleton<HomerepoImpl>(
    HomerepoImpl(
      getIt.get<Apiservices>(),
    ),
  );
}
