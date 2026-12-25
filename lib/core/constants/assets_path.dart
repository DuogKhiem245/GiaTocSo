// Đường dẫn tới ảnh, icon trong lib/assets/.

abstract final class AppAssets {
  static const String _images = 'lib/assets/images';

  static const String logo = '$_images/logo/logo.jpg';
  static const String motifTopLeft = '$_images/logo/motif_top_left.png';
  static const String motifBottomRight = '$_images/logo/motif_bottom_right.png';

  static const String onboarding1 = '$_images/onboarding/onboarding_1.jpg';
  static const String onboarding2 = '$_images/onboarding/onboarding_2.jpg';
  static const String onboarding3 = '$_images/onboarding/onboarding_3.jpg';

  static const String google = '$_images/icons/google.png';
  static const String apple = '$_images/icons/apple.png';

  // Ảnh mẫu, thay bằng ảnh thật khi có dữ liệu.
  static const String clanCrest = '$_images/samples/clan_crest.jpg';
  static const String avatar = '$_images/samples/avatar.jpg';
}
