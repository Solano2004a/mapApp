part of 'map_bloc.dart';

class MapState extends Equatable {
  final bool isInitialized;
  final bool followUser;
  const MapState({this.isInitialized = false, this.followUser = false});

  @override
  List<Object> get props => [isInitialized, followUser];

  MapState copyWith({bool? isInitialized, bool? followUser}) => MapState(
    isInitialized: isInitialized ?? this.isInitialized,
    followUser: followUser ?? this.followUser,
  );
}
