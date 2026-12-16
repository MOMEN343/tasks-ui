abstract final class KhayatiDimensions {
  static const double onboardingHorizontalPadding = 24;
  static const double onboardingTopSpacing = 24;
  static const double onboardingImageTopPadding = 24;
  static const double onboardingContentHeightFactor = 0.78;
  static const double onboardingImageTextSpacing = 29;
  static const double onboardingTitleSubtitleSpacing = 8;
  static const double onboardingLoginAreaHeight = 48;
  static const double onboardingBottomSpacing = 8;
  static double onboardingContentHeight(double availableHeight) {
    return availableHeight * onboardingContentHeightFactor;
  }

  static const double splashLogoWidth = 180;
  static const double splashSubtitleBottomPadding = 24;
}
