import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dio/dio.dart';
import '../network/dio_consumer.dart';

final sl = GetIt.instance;

class ServicesLocator {
  static Future<void> init() async {
    // Shared Preferences
    final sharedPrefs = await SharedPreferences.getInstance();
    sl.registerLazySingleton(() => sharedPrefs);

    // Dio
    sl.registerLazySingleton(() => Dio());
    sl.registerLazySingleton(() => DioConsumer(client: sl()));

    // Blocs
    // sl.registerFactory(() => DashboardBloc());
  }
}
