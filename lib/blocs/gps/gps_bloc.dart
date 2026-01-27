import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

part 'gps_event.dart';
part 'gps_state.dart';

class GpsBloc extends Bloc<GpsEvent, GpsState> {
  StreamSubscription? gpsServiceSubscription;

  GpsBloc()
    : super(GpsState(isGpsEnabled: false, isGpsPermissionGranted: false)) {
    on<GpsandPermissionEvent>(
      (event, emit) => emit(
        state.copyWith(
          isGpsEnabled: event.isGpsEnabled,
          isGpsPermissionGranted: event.isPermissionGranted,
        ),
      ),
    );

    _init();
  }

  Future<void> _init() async {
    final gpsInitStatus = await Future.wait([
      _checkGPSStatus(),
      _isPermissionGranted(),
    ]);
    // LocationPermission permission;

    add(
      GpsandPermissionEvent(
        isPermissionGranted: gpsInitStatus[1],
        isGpsEnabled: gpsInitStatus[0],
      ),
    );

    // if (isGpsEnabled) {
    //   //todo: implementar la ubicacion del dispositivo luego de obtener todos los permisos
    //   Position position = await _determinePosition();
    // }
  }

  Future<bool> _checkGPSStatus() async {
    bool isGpsEnabled = await Geolocator.isLocationServiceEnabled();

    gpsServiceSubscription = Geolocator.getServiceStatusStream().listen((
      event,
    ) {
      final isEnabled = event.index == 1 ? true : false;
      // print(isEnabled);
      add(
        GpsandPermissionEvent(
          isGpsEnabled: isEnabled,
          isPermissionGranted: state.isGpsPermissionGranted,
        ),
      );
    });
    return isGpsEnabled;
  }

  Future<bool> _isPermissionGranted() async {
    final isPermissionGranted = Permission.location.isGranted;
    return isPermissionGranted;
  }

  Future<Position> _determinePosition() async {
    LocationPermission permission;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.deniedForever) {
        return Future.error("Permission to access location was denied");
      }
    }
    return await Geolocator.getCurrentPosition();
  }

  Future<void> askGpsLocation() async {
    final permission = await Permission.location.request();
    switch (permission) {
      case PermissionStatus.granted:
        add(
          GpsandPermissionEvent(
            isPermissionGranted: true,
            isGpsEnabled: state.isGpsEnabled,
          ),
        );
        break;

      case PermissionStatus.denied:
      case PermissionStatus.limited:
      case PermissionStatus.restricted:
      case PermissionStatus.permanentlyDenied:
      case PermissionStatus.provisional:
        add(
          GpsandPermissionEvent(
            isPermissionGranted: false,
            isGpsEnabled: state.isGpsEnabled,
          ),
        );
        openAppSettings();
    }
  }

  @override
  Future<void> close() {
    gpsServiceSubscription?.cancel();
    return super.close();
  }
}
