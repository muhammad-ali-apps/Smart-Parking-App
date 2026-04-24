import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../app_widgets/maps.dart';

class ParkingLocation extends StatefulWidget {
  const ParkingLocation({super.key});

  @override
  State<ParkingLocation> createState() => _ParkingLocationState();
}

class _ParkingLocationState extends State<ParkingLocation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: 100.h,
        width: 100.w,
        child: Stack(
          children: [
            const MapSample(),
            Positioned(
              top: 50,
              left: 16,
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
