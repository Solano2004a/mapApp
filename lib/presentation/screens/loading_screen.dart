import 'package:app_maps/blocs/gps/gps_bloc.dart';
import 'package:app_maps/presentation/screens/gps_access_screen.dart';
import 'package:app_maps/presentation/screens/map_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<GpsBloc, GpsState>(
        builder: (context, state) {
          return state.allGranted ? MapScreen() : GpsAccessScreen();
        },
      ),
    );
  }
}
