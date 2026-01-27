import 'package:app_maps/blocs/location/location_bloc.dart';
import 'package:app_maps/blocs/map/map_bloc.dart';
import 'package:app_maps/presentation/views/map_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_utils/get_utils.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  @override
  void initState() {
    super.initState();
    final blocLocation = BlocProvider.of<LocationBloc>(context);
    blocLocation.startFollowingUser();
  }

  @override
  void dispose() {
    final blocLocation = BlocProvider.of<LocationBloc>(context);
    blocLocation.stopFollowingUser();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<LocationBloc, LocationState>(
        builder: (context, state) {
          if (state.lastLocationUser == null) {
            return Center(child: Text("Please wait..."));
          }

          // return Center(
          //   child: Text(
          //     'Lat: ${state.lastLocationUser?.latitude}, Long: ${state.lastLocationUser?.longitude}',
          //   ),
          // );
          return SingleChildScrollView(
            child: Stack(
              children: [
                MapView(lastUserLocation: state.lastLocationUser!),

                //todo: create goToUser button
              ],
            ),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [btnCurrentLocation(context)],
      ),
    );
  }

  Widget btnCurrentLocation(BuildContext context) {
    final blocLocation = BlocProvider.of<LocationBloc>(context);
    final blocMap = BlocProvider.of<MapBloc>(context);
    return Container(
      margin: EdgeInsets.only(bottom: 64),
      child: CircleAvatar(
        radius: 24,
        child: IconButton(
          iconSize: 32,
          color: Colors.red,
          onPressed: () {
            final currentUserPosition = blocLocation.state.lastLocationUser;

            if (currentUserPosition == null) return;

            blocMap.moveCamera(currentUserPosition);
          },
          icon: Icon(Icons.my_location_outlined),
        ),
      ),
    );
  }
}
