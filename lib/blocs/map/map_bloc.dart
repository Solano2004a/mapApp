import 'dart:convert';

import 'package:app_maps/config/theme/map_theme.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'map_event.dart';
part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  GoogleMapController? _mapController;
  MapBloc() : super(MapState()) {
    on<OnMapCreatedEvent>(_initMap);
  }

  void _initMap(OnMapCreatedEvent event, Emitter<MapState> emit) {
    _mapController = event.mapController;

    // _mapController?.setMapStyle(jsonEncode(mapTheme));

    emit(state.copyWith(isInitialized: true));
  }

  void moveCamera(LatLng newLocation) {
    final newUserLoc = CameraUpdate.newLatLng(newLocation);
    _mapController?.animateCamera(newUserLoc);
  }
}
