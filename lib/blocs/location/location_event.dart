part of 'location_bloc.dart';

sealed class LocationEvent extends Equatable {
  const LocationEvent();

  @override
  List<Object> get props => [];
}

class OnNewUserLocationEvent extends LocationEvent {
  final LatLng newUserLocation;

  const OnNewUserLocationEvent(this.newUserLocation);
}

class OnStartFollowingUser extends LocationEvent {
  final bool isFollowing;
  const OnStartFollowingUser(this.isFollowing);
}

class OnStopFollowingUser extends LocationEvent {
  final bool isFollowing;
  const OnStopFollowingUser(this.isFollowing);
}
