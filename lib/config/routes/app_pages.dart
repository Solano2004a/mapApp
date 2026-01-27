import 'package:app_maps/config/routes/app_routes.dart';
import 'package:app_maps/presentation/screens/gps_access_screen.dart';
import 'package:app_maps/presentation/screens/loading_screen.dart';
import 'package:app_maps/presentation/screens/map_screen.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

class AppPages {
  static final initial = AppRoutes.loading;
  static final pages = [
    GetPage(name: AppRoutes.map, page: () => MapScreen()),
    GetPage(name: AppRoutes.gpsAccess, page: () => GpsAccessScreen()),
    GetPage(name: AppRoutes.loading, page: () => LoadingScreen()),
  ];
}
