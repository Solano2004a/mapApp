import 'package:app_maps/blocs/gps/gps_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GpsAccessScreen extends StatelessWidget {
  const GpsAccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: BlocBuilder<GpsBloc, GpsState>(
          builder: (context, state) {
            // print(state);
            return !state.isGpsEnabled ? _EnableGps() : _GpsAccessButton();
          },
        ),
      ),
    );
  }
}

class _EnableGps extends StatelessWidget {
  const _EnableGps();

  @override
  Widget build(BuildContext context) {
    return Center(child: Text("You need to enable gps on your device"));
  }
}

class _GpsAccessButton extends StatelessWidget {
  const _GpsAccessButton();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Gps access is required"),
          MaterialButton(
            onPressed: () {
              final requestGpsAccess = BlocProvider.of<GpsBloc>(context);
              requestGpsAccess.askGpsLocation();
            },
            color: Colors.black,
            elevation: 1,
            shape: StadiumBorder(),
            child: Text(
              "Request Access",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
