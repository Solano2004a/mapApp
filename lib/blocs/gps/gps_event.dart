part of 'gps_bloc.dart';

sealed class GpsEvent extends Equatable {
  const GpsEvent();

  @override
  List<Object> get props => [];
}

class GpsandPermissionEvent extends GpsEvent {
  final bool isPermissionGranted;
  final bool isGpsEnabled;

  const GpsandPermissionEvent({
    required this.isPermissionGranted,
    required this.isGpsEnabled,
  });
}
