part of 'location_bloc.dart';

class LocationState extends Equatable {
  final bool followingUser;

  //todo: last geolocation
  //history
  final LatLng? lastLocationUser;
  final List<LatLng> historyLocations;

  const LocationState({
    this.followingUser = false,
    this.lastLocationUser,
    historyLocations,
  }) : historyLocations = historyLocations ?? const [];

  @override
  List<Object?> get props => [
    followingUser,
    lastLocationUser,
    historyLocations,
  ];

  LocationState copyWith({followingUser, lastLocationUser, historyLocations}) =>
      LocationState(
        followingUser: followingUser ?? this.followingUser,
        lastLocationUser: lastLocationUser ?? this.lastLocationUser,
        historyLocations: historyLocations ?? this.historyLocations,
      );
}
