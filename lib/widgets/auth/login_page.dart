import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:navika/utilities/navika_helpers.dart';
import 'package:navika/widgets/auth/login_button.dart';
import 'package:nrs_flutter_lib/widgets/n_login_page.dart';

/// Asks the user to sign in, after the first run and while logged out.
class LoginPage extends StatelessWidget {
  const LoginPage({super.key, this.onLogin, this.onSkip});

  final VoidCallback? onLogin;
  final VoidCallback? onSkip;

  @override
  Widget build(BuildContext context) {
    return NLoginPage(
      banner: SvgPicture.asset(
        'assets/banners/home-cases-hero-kilim.svg',
        fit: BoxFit.cover,
      ),
      appName: 'Navika',
      title: N.t('loginBannerTitle'),
      details: N.t('loginBannerDetails'),
      loginButton: LoginButton(onLogin: onLogin),
      skipLabel: N.t('skipLogin'),
      onSkip: onSkip,
    );
  }
}
