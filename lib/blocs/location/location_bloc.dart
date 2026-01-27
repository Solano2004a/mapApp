import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

part 'location_event.dart';
part 'location_state.dart';

class LocationBloc extends Bloc<LocationEvent, LocationState> {
  StreamSubscription? positionStream;

  LocationBloc() : super(LocationState()) {
    on<OnStartFollowingUser>((event, emit) {
      emit(state.copyWith(followingUser: event.isFollowing));
    });

    on<OnStopFollowingUser>(
      (event, emit) => state.copyWith(followingUser: event.isFollowing),
    );
    on<OnNewUserLocationEvent>((event, emit) {
      emit(
        state.copyWith(
          lastLocationUser: event.newUserLocation,
          historyLocations: [...state.historyLocations, event.newUserLocation],
        ),
      );
    });
  }

  Future getCurrentPosition() async {
    Position position = await Geolocator.getCurrentPosition();
    add(OnNewUserLocationEvent(LatLng(position.latitude, position.longitude)));
    // print('Position: $position');
  }

  void startFollowingUser() {
    //positionStream variable not required in this line
    positionStream = Geolocator.getPositionStream().listen((event) {
      final position = event;
      // print('position: $position');
      add(
        OnNewUserLocationEvent(LatLng(position.latitude, position.longitude)),
      );

      add(OnStartFollowingUser(true));
    });
  }

  void stopFollowingUser() {
    add(OnStopFollowingUser(false));
    positionStream?.cancel();
  }

  @override
  Future<void> close() {
    stopFollowingUser();
    return super.close();
  }
}
