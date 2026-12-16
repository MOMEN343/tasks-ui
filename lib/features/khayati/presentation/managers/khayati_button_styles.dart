import 'package:flutter/material.dart';

abstract final class KhayatiButtonStyles {
  static final ButtonStyle onboardingLoginButton =
      TextButton.styleFrom(
    minimumSize: Size.zero,
    padding: EdgeInsets.zero,
    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
  );
}