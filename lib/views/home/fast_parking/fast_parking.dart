import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:sizer/sizer.dart';

import '../../../app_widgets/custom_appbar/appbar.dart';
import '../../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../../../app_widgets/custom_column.dart';
import '../../bookings/booking_details.dart';
import '../../constants/text_styles/app_subtitle_text.dart';
import '../../constants/text_styles/semi_bold_text.dart';
import '../book_parking.dart';

class FastParking extends StatefulWidget {
  const FastParking({super.key, this.forBookingDetails});

  final bool? forBookingDetails;

  @override
  State<FastParking> createState() => _FastParkingState();
}

class _FastParkingState extends State<FastParking> {
  MobileScannerController cameraController = MobileScannerController();
  bool isScanned = false;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 10), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        widget.forBookingDetails == true
            ? MaterialPageRoute(
                builder: (_) => const BookingDetails(forUpcomingBookings: true),
              )
            : MaterialPageRoute(
                builder: (_) => const BookParking(forFastParking: true),
              ),
      );
    });
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  void onDetect(BarcodeCapture capture) {
    if (isScanned) return;

    final List<Barcode> barcodes = capture.barcodes;
    if (barcodes.isEmpty) return;

    final String? code = barcodes.first.rawValue;
    if (code != null) {
      setState(() {
        isScanned = true;
      });

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('QR Code Scanned'),
          content: Text('Parking Space: $code'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  isScanned = false;
                });
              },
              child: const Text('Scan Again'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Book Now'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarr(
        title: widget.forBookingDetails == true
            ? 'Confirm Arrival'
            : 'Fast Parking',
      ),
      body: CustomColumn(
        children: [
          AppSubtitleText(
            text: widget.forBookingDetails == true
                ? 'Point your camera at the parking space QR code to confirm arrival'
                : 'Point your camera at the parking space QR code to instant booking',
          ),
          const Gap(25),
          scanner(),
          const Gap(25),

          CustomMultipurposeContainer(
            bgColor: Colors.white,
            needBorder: true,
            borderRad: 20,

            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SemiBoldText(text: 'How it works'),
                    const Gap(4),
                    AppSubtitleText(
                      maxLines: 3,
                      fontSize: 14,
                      text: widget.forBookingDetails == true
                          ? "Position the QR code within the frame. We'll automatically detect it and confirm your arrival."
                          : "Position the QR code within the frame. We'll automatically detect it and start your fast booking.",
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget scanner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: SizedBox(
        height: 57.h,
        child: Stack(
          children: [
            MobileScanner(
              fit: BoxFit.cover,

              controller: cameraController,
              onDetect: onDetect,
            ),
            Center(
              child: Container(
                width: 65.w,
                height: 30.h,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.cyan, width: 3),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            Positioned(
              bottom: 15,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      cameraController.toggleTorch();
                    },
                    icon: ValueListenableBuilder<MobileScannerState>(
                      valueListenable: cameraController,
                      builder: (context, state, child) {
                        switch (state.torchState) {
                          case TorchState.off:
                          case TorchState.unavailable:
                          case TorchState.auto:
                            return const Icon(
                              Icons.flash_off,
                              color: Colors.white,
                              size: 32,
                            );
                          case TorchState.on:
                            return const Icon(
                              Icons.flash_on,
                              color: Colors.yellow,
                              size: 32,
                            );
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 40),
                  IconButton(
                    onPressed: () {
                      cameraController.switchCamera();
                    },
                    icon: const Icon(
                      Icons.cameraswitch,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
