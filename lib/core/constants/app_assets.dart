abstract final class AppAssets {
  static const logo = 'assets/images/logo.png';
  static const wordmark = 'assets/images/wordmark.png';

  // صور من Unsplash و Pexels، مصادرها في CREDITS.md
  static const _setups = 'assets/images/setups';
  static const categoryDesign = '$_setups/category_design.jpg';
  static const authBackground = '$_setups/auth_background.jpg';
  static const banner = '$_setups/banner.jpg';
  static const buildStarter = '$_setups/build_starter.jpg';
  static const buildPro = '$_setups/build_pro.jpg';
  static const buildMax = '$_setups/build_max.jpg';
  static const buildStream = '$_setups/build_stream.jpg';
  static String product(String name) => 'assets/images/products/$name.jpg';

  static const gallery = [
    '$_setups/gallery_1.jpg',
    '$_setups/gallery_2.jpg',
    '$_setups/gallery_3.jpg',
    '$_setups/gallery_4.jpg',
    '$_setups/gallery_5.jpg',
    '$_setups/gallery_6.jpg',
    '$_setups/gallery_7.jpg',
    '$_setups/gallery_8.jpg',
    '$_setups/gallery_9.jpg',
  ];
}
