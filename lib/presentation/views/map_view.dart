import 'package:app_maps/blocs/map/map_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapView extends StatelessWidget {
  final LatLng lastUserLocation;
  const MapView({super.key, required this.lastUserLocation});

  @override
  Widget build(BuildContext context) {
    final mapBloc = BlocProvider.of<MapBloc>(context);
    final CameraPosition initialCameraPosition = CameraPosition(
      target: lastUserLocation,
      zoom: 15,
    );

    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: size.width,
      height: size.height,
      child: GoogleMap(
        initialCameraPosition: initialCameraPosition,
        compassEnabled: true,
        // mapToolbarEnabled: false,
        zoomGesturesEnabled: false,
        onMapCreated: (context) => mapBloc.add(OnMapCreatedEvent(context)),
      ),
    );
  }
}
