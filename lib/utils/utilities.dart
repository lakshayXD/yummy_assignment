import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:yummy_assignment/constants/app_constants.dart';
import 'package:yummy_assignment/theme/app_colors.dart';
import 'package:yummy_assignment/widgets/top_snackbar.dart';

import 'globals.dart';

class Utilities {
  /// Method for showing top info snack bar
  static void showTopSnackBar(String message, {String? notificationUrl}) {
    final navigatorState = Globals.navigatorKey.currentState;
    final OverlayState? overlay = navigatorState?.overlay;
    if (overlay == null) return;

    late final OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => TopSnackBar(
        snackBarText: message,
        snackBarIcon: const Icon(Icons.info_outline, color: AppColors.white),
        notificationUrl: notificationUrl,
        onClose: () {
          if (overlayEntry.mounted) {
            overlayEntry.remove();
          }
        },
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(const Duration(seconds: 12), () {
      if (overlayEntry.mounted) {
        overlayEntry.remove();
      }
    });
  }

  ///method for building lottie animation
  static Widget getLottieIcon(
    String lottieImage,
    double? height,
    double? width,
  ) {
    return Lottie.asset(
      lottieImage,
      width: width ?? AppConstants.primaryIconSize,
      height: height ?? AppConstants.primaryIconSize,
      fit: BoxFit.fill,
    );
  }
}
